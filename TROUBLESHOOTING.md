# Troubleshooting Guide

This document details common issues during installation and how to resolve them without altering the project's base configuration.

## 🛑 Critical Infrastructure Issues

### 1. Error: `Docker is not running` or `Connection refused` when starting Supabase
- **Cause**: Docker Desktop is not started or WSL2 is not responding.
- **Manual Solution**:
  1. Open Docker Desktop.
  2. Wait to see the green indicator in the bottom-left corner.
  3. Run `supabase start` again.
- **Agent Behavior**: The agent must abort and ask you to start Docker. It **must never** attempt to reconfigure the Docker network.

### 2. Error: `Port 54321 is already in use`
- **Cause**: You have another instance of Supabase or Postgres running.
- **Manual Solution**:
  1. Run `supabase stop --no-backup`.
  2. Or kill the process using the port: `netstat -ano | findstr :54321` and `taskkill /PID <PID> /F`.
- **What NOT to do**: Do not change the port in `config.toml` just to make it work temporarily. This breaks team consistency.

## 📦 Dependency Issues (Melos/Flutter)

### 3. Error: `Melos bootstrap failed` or `Pub get failed`
- **Cause**: Conflicts in `pubspec.lock` or incompatible Dart versions.
- **Solution**:
  ```powershell
  # Safe deep clean
  melos clean
  flutter clean
  rm pubspec.lock # In the root and packages if necessary
  melos bootstrap
  ```

### 4. Error: `BuildRunner` Conflicting outputs
- **Cause**: Old generated `.g.dart` or `.freezed.dart` files do not match the new code.
- **Solution**:
  The setup command already includes `--delete-conflicting-outputs`, but if it persists:
  1. Manually delete the problematic files.
  2. Run `melos run build:runner`.

## 🤖 Preventing "Agent Chaos" (Anti-breakage rules)

To prevent the AI Agent from attempting to "fix" the code when the problem is the environment:

1. **Golden Rule**: If an infrastructure command fails (`docker`, `supabase`, `melos bootstrap`), the error is the **ENVIRONMENT**, not the CODE.
   - **Action**: The Agent must stop and report the environment error.
   - **Forbidden**: Modifying `pubspec.yaml` or Dart code to "evade" the error.

2. **Port Validation**: Before blaming the Supabase configuration, check if the port is free.

3. **Symlinks on Windows**:
   - Melos uses symbolic links. If they fail, ensure you have `Developer Mode` enabled in Windows or run the terminal as Administrator.

---
_If the issue persists after trying these steps, contact the Tech Lead and DO NOT allow the Agent to rewrite configuration files._
