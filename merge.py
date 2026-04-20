import os
import re

lib_dir = "./lib"
merged_file = "./lib/main.dart"

# List of files in sensible order to read
files_to_merge = [
    "main.dart",
    "models/user_model.dart",
    "utils/analytics_service.dart",
    "widgets/business_card_widget.dart",
    "screens/splash_screen.dart",
    "screens/login_screen.dart",
    "screens/signup_screen.dart",
    "screens/home_screen.dart",
    "screens/edit_screen.dart",
    "screens/theme_screen.dart",
    "screens/share_screen.dart",
    "screens/analytics_screen.dart",
]

global_imports = set([
    "import 'dart:ui';",
    "import 'package:flutter/material.dart';",
    "import 'package:lucide_icons/lucide_icons.dart';",
    "import 'package:qr_flutter/qr_flutter.dart';",
    "import 'package:fl_chart/fl_chart.dart';",
    "import 'package:intl/intl.dart';",
])

all_content = []

for rel_path in files_to_merge:
    file_path = os.path.join(lib_dir, rel_path)
    if not os.path.exists(file_path):
        continue
    
    with open(file_path, "r") as f:
        lines = f.readlines()
        all_content.append(f"// ==========================================\n")
        all_content.append(f"// File: {rel_path}\n")
        all_content.append(f"// ==========================================\n")
        for line in lines:
            # Check if it's an import statement
            if line.startswith("import "):
                # If it's a package or dart core, check if already in global imports. If not, add it.
                if "package:" in line or "dart:" in line:
                    if line.strip() not in global_imports:
                        global_imports.add(line.strip())
                continue # Skip writing the import directly inline
            
            all_content.append(line)
        all_content.append("\n\n")

# Write to merged file
with open(merged_file, "w") as f:
    for imp in sorted(list(global_imports)):
        f.write(imp + "\n")
    f.write("\n")
    f.writelines(all_content)

print(f"Successfully merged into {merged_file}")
