#!/usr/bin/env python3
"""Generate modules.json and MODULES.md from Terraform source files."""

from __future__ import annotations

import json
import os
import re
from pathlib import Path


PROVIDER = "azurerm"
PROVIDER_VERSION = ">= 4.0"
TERRAFORM_VERSION = ">= 1.9.0"
REPOSITORY = "https://github.com/Narcoleptic-Fox/terraform-azure-modules"
DOCS = "https://narcoleptic-fox.github.io/terraform-azure-modules"
REF = "v0.1.0"


def _read(path: Path) -> str:
    if not path.exists():
        return ""
    return path.read_text(encoding="utf-8")


def _extract_block(content: str, start: int) -> str:
    depth = 1
    index = start
    while index < len(content) and depth > 0:
        if content[index] == "{":
            depth += 1
        elif content[index] == "}":
            depth -= 1
        index += 1
    return content[start : index - 1]


def _string_attr(block: str, attr: str) -> str:
    match = re.search(rf'{attr}\s*=\s*"([^"]*)"', block)
    return match.group(1) if match else ""


def parse_variables(path: Path) -> dict[str, dict[str, object]]:
    variables: dict[str, dict[str, object]] = {}
    content = _read(path)
    for match in re.finditer(r'variable\s+"([A-Za-z0-9_]+)"\s*\{', content):
        name = match.group(1)
        block = _extract_block(content, match.end())
        type_match = re.search(r"^\s*type\s*=\s*(.+?)\s*$", block, re.MULTILINE)
        has_default = bool(re.search(r"^\s*default\s*=", block, re.MULTILINE))
        sensitive = bool(re.search(r"^\s*sensitive\s*=\s*true", block, re.MULTILINE))
        variables[name] = {
            "description": _string_attr(block, "description"),
            "type": type_match.group(1).strip() if type_match else "any",
            "required": not has_default,
            "sensitive": sensitive,
        }
    return variables


def parse_outputs(path: Path) -> dict[str, dict[str, object]]:
    outputs: dict[str, dict[str, object]] = {}
    content = _read(path)
    for match in re.finditer(r'output\s+"([A-Za-z0-9_]+)"\s*\{', content):
        name = match.group(1)
        block = _extract_block(content, match.end())
        outputs[name] = {
            "description": _string_attr(block, "description"),
            "sensitive": bool(re.search(r"^\s*sensitive\s*=\s*true", block, re.MULTILINE)),
        }
    return outputs


def parse_enforcements(path: Path) -> list[str]:
    enforcements: list[str] = []
    in_block = False
    for line in _read(path).splitlines():
        if "Security enforcements" in line:
            in_block = True
            continue
        if in_block and line.startswith("#   -"):
            enforcements.append(line.replace("#   - ", "", 1).strip())
        elif in_block and not line.startswith("#"):
            break
    return enforcements


def discover_modules(repo_root: Path) -> dict[str, dict[str, object]]:
    modules: dict[str, dict[str, object]] = {}
    modules_dir = repo_root / "modules"
    for category_path in sorted(path for path in modules_dir.iterdir() if path.is_dir()):
        for module_path in sorted(path for path in category_path.iterdir() if path.is_dir()):
            if not (module_path / "main.tf").is_file():
                continue
            category = category_path.name
            name = module_path.name
            key = f"{category}/{name}"
            modules[key] = {
                "category": category,
                "name": name,
                "source": f"git::{REPOSITORY}.git//modules/{key}?ref={REF}",
                "security_enforcements": parse_enforcements(module_path / "main.tf"),
                "variables": parse_variables(module_path / "variables.tf"),
                "outputs": parse_outputs(module_path / "outputs.tf"),
            }
    return modules


def generate_markdown(manifest: dict[str, object]) -> str:
    modules = manifest["modules"]
    assert isinstance(modules, dict)
    lines = [
        "# terraform-azure-modules - AI Reference",
        "",
        "> Security-first Terraform modules for Azure.",
        f"> Repo: {manifest['repository']}",
        f"> Docs: {manifest['docs']}",
        f"> Terraform {manifest['terraform_version']} | AzureRM Provider {manifest['provider_version']}",
        "",
        "## Module Catalog",
        "",
    ]
    current_category = ""
    for key, module in modules.items():
        assert isinstance(module, dict)
        category = str(module["category"])
        if category != current_category:
            current_category = category
            lines.extend([f"### {category.title()}", ""])
        variables = module["variables"]
        outputs = module["outputs"]
        enforcements = module["security_enforcements"]
        assert isinstance(variables, dict)
        assert isinstance(outputs, dict)
        assert isinstance(enforcements, list)
        required = [name for name, meta in variables.items() if meta["required"]]
        lines.append(f"**{module['name']}** - `modules/{key}`")
        lines.append(f"  Source: `{module['source']}`")
        lines.append(f"  Required: `{'  '.join(required) if required else 'none'}`")
        lines.append(f"  Outputs: `{'  '.join(outputs.keys()) if outputs else 'none'}`")
        if enforcements:
            lines.append(f"  Enforced: {'  '.join(str(item) for item in enforcements[:3])}")
        lines.append("")
    lines.extend(
        [
            "## Common Wiring Patterns",
            "",
            "```",
            "Virtual network:      module.network.id, module.network.subnet_ids",
            "Storage account:      module.storage.id, module.storage.primary_blob_endpoint",
            "Key Vault:            module.key_vault.id, module.key_vault.vault_uri",
            "SQL Database:         module.sql.server_id, module.sql.database_id",
            "Managed identity:     module.identity.principal_id, module.identity.client_id",
            "Role assignment:      module.assignment.id",
            "```",
            "",
            "## Security (Always Enforced)",
            "",
            "- TLS 1.2 minimum on stateful services",
            "- Storage public access disabled and network default deny",
            "- Key Vault soft delete and purge protection",
            "- SQL public network access disabled and TDE enabled",
            "- Managed identities instead of client secrets",
            "- Role assignments reject broad Owner grants by default",
        ]
    )
    return "\n".join(lines) + "\n"


def main() -> None:
    repo_root = Path(__file__).resolve().parent.parent
    modules = discover_modules(repo_root)
    manifest = {
        "schema_version": "1.0",
        "provider": PROVIDER,
        "provider_version": PROVIDER_VERSION,
        "terraform_version": TERRAFORM_VERSION,
        "repository": REPOSITORY,
        "docs": DOCS,
        "module_count": len(modules),
        "modules": modules,
    }
    (repo_root / "modules.json").write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
    (repo_root / "MODULES.md").write_text(generate_markdown(manifest), encoding="utf-8")
    total_variables = sum(len(module["variables"]) for module in modules.values())
    total_outputs = sum(len(module["outputs"]) for module in modules.values())
    print("Generated modules.json and MODULES.md")
    print(f"  Modules: {manifest['module_count']}")
    print(f"  Variables: {total_variables}")
    print(f"  Outputs: {total_outputs}")


if __name__ == "__main__":
    main()
