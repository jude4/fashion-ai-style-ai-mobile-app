---
name: Aura Nouveau
colors:
  surface: '#131313'
  surface-dim: '#131313'
  surface-bright: '#393939'
  surface-container-lowest: '#0e0e0e'
  surface-container-low: '#1b1b1b'
  surface-container: '#1f1f1f'
  surface-container-high: '#2a2a2a'
  surface-container-highest: '#353535'
  on-surface: '#e2e2e2'
  on-surface-variant: '#c4c7c8'
  inverse-surface: '#e2e2e2'
  inverse-on-surface: '#303030'
  outline: '#8e9192'
  outline-variant: '#444748'
  surface-tint: '#c6c6c7'
  primary: '#ffffff'
  on-primary: '#2f3131'
  primary-container: '#e2e2e2'
  on-primary-container: '#636565'
  inverse-primary: '#5d5f5f'
  secondary: '#e9c349'
  on-secondary: '#3c2f00'
  secondary-container: '#af8d11'
  on-secondary-container: '#342800'
  tertiary: '#ffffff'
  on-tertiary: '#4a0080'
  tertiary-container: '#f0dbff'
  on-tertiary-container: '#8247b9'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#e2e2e2'
  primary-fixed-dim: '#c6c6c7'
  on-primary-fixed: '#1a1c1c'
  on-primary-fixed-variant: '#454747'
  secondary-fixed: '#ffe088'
  secondary-fixed-dim: '#e9c349'
  on-secondary-fixed: '#241a00'
  on-secondary-fixed-variant: '#574500'
  tertiary-fixed: '#f0dbff'
  tertiary-fixed-dim: '#ddb7ff'
  on-tertiary-fixed: '#2c0050'
  on-tertiary-fixed-variant: '#622599'
  background: '#131313'
  on-background: '#e2e2e2'
  surface-variant: '#353535'
typography:
  display-lg:
    fontFamily: Playfair Display
    fontSize: 42px
    fontWeight: '700'
    lineHeight: 48px
    letterSpacing: -0.02em
  headline-lg:
    fontFamily: Playfair Display
    fontSize: 32px
    fontWeight: '600'
    lineHeight: 40px
  headline-lg-mobile:
    fontFamily: Playfair Display
    fontSize: 28px
    fontWeight: '600'
    lineHeight: 36px
  title-md:
    fontFamily: Plus Jakarta Sans
    fontSize: 20px
    fontWeight: '600'
    lineHeight: 28px
  body-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 16px
    fontWeight: '400'
    lineHeight: 24px
  body-sm:
    fontFamily: Plus Jakarta Sans
    fontSize: 14px
    fontWeight: '400'
    lineHeight: 20px
  label-caps:
    fontFamily: Plus Jakarta Sans
    fontSize: 12px
    fontWeight: '700'
    lineHeight: 16px
    letterSpacing: 0.1em
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  unit: 4px
  margin-mobile: 24px
  gutter-mobile: 16px
  stack-sm: 8px
  stack-md: 16px
  stack-lg: 32px
  section-gap: 48px
---

## Brand & Style

The design system is engineered for a premium, high-fashion AI ecosystem. It bridges the gap between digital precision and tactile luxury, targeting a sophisticated audience that values editorial aesthetics and cutting-edge technology. 

The visual language is rooted in **Minimalism** and **Glassmorphism**, creating a sense of "digital silk"—interfaces that feel lightweight, translucent, and expensive. The UI evokes an emotional response of exclusivity and intelligence, utilizing high-contrast visuals balanced by soft, atmospheric blurs. Every interaction should feel intentional, quiet, and effortless, mirroring the experience of a luxury boutique.

## Colors

The palette is anchored in a "Midnight Luxe" theme. The default mode is **Dark**, using an absolute black (#000000) background to allow glassmorphic elements and gold accents to pop with cinematic clarity.

- **Primary White:** Used for high-readability typography and core iconography.
- **Gold Accents:** Reserved for "hero" actions, premium status indicators, and call-to-action borders. It represents the "Style AI" intelligence.
- **Deep Purple Gradients:** Utilized for background atmospheric glows (mesh gradients) and active state highlights, providing a futuristic, tech-forward depth.
- **Glass Layers:** Semi-transparent whites and greys (opacity 5-12%) form the structural basis of the UI.

## Typography

This design system employs a sophisticated pairing of an editorial serif and a modern geometric sans-serif. 

**Playfair Display** is used for headlines and display text to evoke the feeling of a high-end fashion magazine. **Plus Jakarta Sans** provides a clean, highly legible contrast for UI elements, labels, and body copy, ensuring the technical aspects of the AI feel accessible and modern. 

For mobile, headlines are tightened to prevent awkward line breaks, while body text maintains a generous line height to enhance the airy, premium feel.

## Layout & Spacing

The layout philosophy follows a **Fluid Grid** model with generous margins to enforce a sense of luxury through whitespace. On mobile, a 24px side margin is mandatory to ensure content does not feel crowded.

Spacing follows a 4px base unit, but emphasizes large "breathing rooms" (32px+) between sections. Content should be vertically stacked using a hierarchical rhythm: tight spacing for related metadata (8px), medium spacing for block elements (16px), and large gaps for distinct conceptual sections (48px).

## Elevation & Depth

Depth is achieved through **Glassmorphism** and atmospheric lighting rather than traditional shadows.

1.  **Base Layer:** Solid #000000.
2.  **Atmospheric Layer:** Soft, large-scale blurs of Deep Purple (#2E0854) at 20% opacity, positioned behind primary content cards.
3.  **Glass Containers:** Background blur (20px to 40px) with a semi-transparent fill (White at 8% opacity). 
4.  **Outer Glows:** Instead of drop shadows, "Primary" elements use a subtle gold or purple outer glow (spread 10px, opacity 15%) to appear as if they are emitting light.
5.  **Borders:** 1px "Hairline" borders are used on all glass containers. These borders should use a linear gradient (Top-Left: White 20% to Bottom-Right: White 5%) to simulate light hitting an edge.

## Shapes

The shape language is defined by ultra-soft, organic curves. While the system uses a base "Rounded" setting, hero components like cards and containers utilize **2XL (24px)** and **3XL (32px)** corner radii to create a friendly yet sophisticated silhouette. Smaller interactive elements like buttons and chips use a 12px radius to maintain a consistent visual flow without appearing too "bubbly."

## Components

- **Glassmorphic Cards:** High-blur (30px) background, 1px white-to-transparent border, 24px corner radius. Used for product displays and AI insights.
- **Gold-Outlined Buttons:** Ghost-style buttons with a 1.5px solid Gold (#D4AF37) border. Text should be white or gold. On press, the button fills with the Gold Gradient.
- **Premium Input Fields:** Background-less or dark-filled with only a bottom 1px border that glows Purple when focused. Labels use `label-caps`.
- **Elegant Loading States:** Instead of spinners, use a shimmering "Gold Thread" progress bar or a soft pulsing mesh gradient background.
- **Interactive Chips:** Small, pill-shaped elements with a 10% white fill and 12px blur, used for fashion tags or category filters.
- **AI Recommendation Engine:** A specialized component featuring a Deep Purple mesh background and floating glass cards to signify "Intelligence" is active.