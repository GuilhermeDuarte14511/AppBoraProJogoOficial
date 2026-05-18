---
name: Pitch Performance
colors:
  surface: '#0b1326'
  surface-dim: '#0b1326'
  surface-bright: '#31394d'
  surface-container-lowest: '#060e20'
  surface-container-low: '#131b2e'
  surface-container: '#171f33'
  surface-container-high: '#222a3d'
  surface-container-highest: '#2d3449'
  on-surface: '#dae2fd'
  on-surface-variant: '#c4c9ac'
  inverse-surface: '#dae2fd'
  inverse-on-surface: '#283044'
  outline: '#8e9379'
  outline-variant: '#444933'
  surface-tint: '#abd600'
  primary: '#ffffff'
  on-primary: '#283500'
  primary-container: '#c3f400'
  on-primary-container: '#556d00'
  inverse-primary: '#506600'
  secondary: '#d0bcff'
  on-secondary: '#3c0091'
  secondary-container: '#571bc1'
  on-secondary-container: '#c4abff'
  tertiary: '#ffffff'
  on-tertiary: '#3c2f00'
  tertiary-container: '#ffe083'
  on-tertiary-container: '#7a6200'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#c3f400'
  primary-fixed-dim: '#abd600'
  on-primary-fixed: '#161e00'
  on-primary-fixed-variant: '#3c4d00'
  secondary-fixed: '#e9ddff'
  secondary-fixed-dim: '#d0bcff'
  on-secondary-fixed: '#23005c'
  on-secondary-fixed-variant: '#5516be'
  tertiary-fixed: '#ffe083'
  tertiary-fixed-dim: '#eec200'
  on-tertiary-fixed: '#231b00'
  on-tertiary-fixed-variant: '#574500'
  background: '#0b1326'
  on-background: '#dae2fd'
  surface-variant: '#2d3449'
typography:
  display-lg:
    fontFamily: Lexend
    fontSize: 40px
    fontWeight: '700'
    lineHeight: 48px
    letterSpacing: -0.02em
  headline-md:
    fontFamily: Lexend
    fontSize: 24px
    fontWeight: '600'
    lineHeight: 32px
  title-lg:
    fontFamily: Lexend
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  body-large:
    fontFamily: Inter
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-medium:
    fontFamily: Inter
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-bold:
    fontFamily: Lexend
    fontSize: 12px
    fontWeight: '700'
    lineHeight: 16px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 4px
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
  gutter: 16px
  margin-mobile: 16px
---

## Brand & Style

This design system establishes a high-octane, premium environment for amateur soccer management. It bridges the gap between professional sports broadcasting and cutting-edge fintech. The aesthetic is **Modern Kinetic**, blending Material Design 3 principles with a "Fantasy Sports" card-based layout. 

The goal is to make the local Sunday league feel like the Champions League. It evokes feelings of prestige, competitive energy, and precision. We use high-contrast neon accents against a deep, structural navy base to maintain focus on action-oriented tasks while celebrating player achievement through "legendary" visual cues.

## Colors

The palette is anchored in a **Deep Navy/Charcoal** base to reduce eye strain during evening use at the pitch. 
- **Primary (Neon Green):** Reserved exclusively for high-priority calls to action and success states. It should "pop" against the dark background.
- **Surface (Dark Slate):** Used for cards and containers to create a tiered visual hierarchy.
- **Accents (Gold & Electric Purple):** Used for gamification elements. Gold signifies top-tier rankings and "Legendary" player cards, while Electric Purple identifies special events or "Pro" features.
- **Functional (Orange & Red):** High-visibility colors for logistical updates like pending confirmations or match cancellations.

## Typography

This design system utilizes **Lexend** for headings and labels to lean into its athletic, highly readable, and modern character. **Inter** is used for body copy and data-heavy tables to provide "fintech precision" and technical clarity. 

Headlines should use tight letter-spacing for a more aggressive, impactful "sports headline" feel. Labels for player stats or shirt numbers must always be uppercase to mimic jersey aesthetics.

## Layout & Spacing

The system uses a **Mobile-First Fluid Grid**. On mobile devices, use a 4-column grid with 16px margins. On larger screens, the content should be contained within a 12-column centered layout with a maximum width of 1200px.

Spacing follows a strict 4px/8px baseline rhythm. Components should prioritize "thumb-reachability," with touch targets for primary actions never falling below 48px in height. Large gaps between sections (24px+) are encouraged to prevent the dark UI from feeling cluttered.

## Elevation & Depth

We utilize **Tonal Layering** combined with **Inner Glows** rather than heavy drop shadows. 
- **Level 1 (Background):** #0F172A.
- **Level 2 (Cards/Surface):** #1E293B with a subtle 1px border (#334155).
- **Level 3 (Modals/Popovers):** #1E293B with a 10% white inner stroke and a diffuse 16px blur shadow (Black, 40% opacity).

For "Legendary" elements, use a soft outer glow in the theme color (Gold or Purple) to simulate a rare, backlit card effect.

## Shapes

The shape language is defined by **Rounded (0.5rem - 1.5rem)** corners. 
- **Standard Cards:** 16px (1rem) corner radius for a friendly yet structured feel.
- **Action Buttons:** Fully pill-shaped (rounded-full) for primary calls to action to differentiate them from static cards.
- **Player Avatar Frames:** Octagonal or slightly chamfered corners for "MVP" or "Legendary" cards to evoke a badge-like aesthetic.

## Components

**Buttons:**
Primary buttons are #CCFF00 with black text. They must be a minimum of 56px in height for easy "court-side" tapping with sweaty or moving hands. Use a slight scale-down animation (95%) on press.

**Cards (The "Player Card"):**
Inspired by FIFA Ultimate Team. These cards feature a vertical gradient background. Top-right corner displays the "Overall Rating" (OVR). Use Material Symbols with a 'rounded' style to match the UI.

**Chips:**
Used for match status (e.g., "Confirmed," "Short of Players"). Chips should have a subtle background tint of the status color and high-contrast text.

**Input Fields:**
Dark Slate backgrounds with a 2px Neon Green bottom border on focus. Icons should be placed on the left for quick visual scanning.

**Match-Feed List:**
A vertical list of rounded containers. Each container uses a subtle left-hand border color-coded by the match urgency (Orange for pending, Green for confirmed).

**The "MVP" Highlight:**
A special component using a Gold gradient border and a background-blur (Glassmorphism) effect to elevate a specific player or match event above the standard surface.