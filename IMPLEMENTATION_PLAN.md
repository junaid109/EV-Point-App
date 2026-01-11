# EV Point - Implementation Plan

## Phase 1: Foundation & Architecture (Current Focus)
- [x] **Project Initialization**: Create Flutter app, set up Git, add README/LICENSE.
- [ ] **Architecture Setup**: Implement a scalable folder structure (Feature-first or Clean Architecture).
    - `lib/core` (constants, theme, utils)
    - `lib/features` (auth, home, charging, settings)
    - `lib/shared` (reusable components)
- [ ] **Design System**: Define a premium aesthetics theme.
    - Custom Color Palette (Eco-friendly greens, deep grays/blacks for premium feel).
    - Typography (Modern sans-serif).
    - ThemeConfig class.
- [ ] **Navigation**: Set up a basic routing system (likely GoRouter or basic Navigator for now) and a Main Wrapper with Bottom Navigation.

## Phase 2: Core UX & Dashboard
- [ ] **Home Screen**:
    - "Active Charging" Card (Dynamic animations).
    - "Recent Activity" Summary.
    - Quick Actions (Charge Now, Schedule).
- [ ] **Charging Feature**:
    - Interactive charging session screen.
    - Scheduling interface.

## Phase 3: Advanced Features targeting Job Description
- [ ] **Smart features**: Dummy integration placeholders for Solar/Smart Tariffs.
- [ ] **Parity & Polish**: Micro-animations, Hero transitions, heavy UI polish.

## Phase 4: Testing & CI/CD
- [ ] Local tests setup.
- [ ] CI workflow configuration.
