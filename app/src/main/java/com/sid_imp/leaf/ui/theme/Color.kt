package com.sid_imp.leaf.ui.theme

import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.unit.dp

// Material 3 Expressive / Android 16-17 Pill & Squircle Geometry
val OneUiCardCornerRadius = 28.dp
val OneUiInnerCornerRadius = 22.dp
val OneUiChipCornerRadius = 18.dp

val OneUiCardShape = RoundedCornerShape(OneUiCardCornerRadius)
val OneUiInnerShape = RoundedCornerShape(OneUiInnerCornerRadius)
val OneUiChipShape = RoundedCornerShape(OneUiChipCornerRadius)
val OneUiPillShape = CircleShape

// Deep Expressive Multi-Stop Ambient Gradient Backdrop
val OneUiBgTop = Color(0xFF15122B)
val OneUiBgUpperMid = Color(0xFF0E1021)
val OneUiBgMid = Color(0xFF090B14)
val OneUiBgBottom = Color(0xFF190E24)
val OneUiAmoledBlack = Color(0xFF070912)

val OneUiBackgroundBrush = Brush.verticalGradient(
    colorStops = arrayOf(
        0.0f to OneUiBgTop,
        0.28f to OneUiBgUpperMid,
        0.64f to OneUiBgMid,
        1.0f to OneUiBgBottom
    )
)

// Ambient Radial Glows (Blue-Purple top glow, Pink-Magenta bottom glow)
val OneUiTopGlow = Color(0x304F8CFF)
val OneUiBottomGlow = Color(0x26EC4899)

// Zero-Border Glassmorphism & Soft Tonal Card Surfaces
val OneUiCardSurface = Color(0xD9161A2C)
val OneUiCardSurfaceAlt = Color(0xE01B2138)
val OneUiInnerTile = Color(0xCC212742)
val OneUiInnerTileElevated = Color(0xE62A3254)
val OneUiActiveSurface = Color(0xFF281F47)
val OneUiActiveBorder = Color.Transparent
val OneUiCardSubtleRim = Color.Transparent

// Vibrant Blue-Purple-Pink Brand & Interactive Gradient Brushes
val BindasPrimaryGradient = Brush.horizontalGradient(
    colors = listOf(
        Color(0xFF4F8CFF),
        Color(0xFF8B5CF6),
        Color(0xFFEC4899)
    )
)

val BindasBluePinkGradient = Brush.horizontalGradient(
    colors = listOf(
        Color(0xFF38BDF8),
        Color(0xFF6366F1),
        Color(0xFFEC4899)
    )
)

val LeafBrandTitleBrush = Brush.horizontalGradient(
    colors = listOf(
        Color(0xFF60A5FA),
        Color(0xFFA78BFA),
        Color(0xFFF472B6)
    )
)

val LeafCreatorAccentBrush = Brush.horizontalGradient(
    colors = listOf(
        Color(0xFF93C5FD),
        Color(0xFFC4B5FD),
        Color(0xFFF9A8D4)
    )
)

// Primary Expressive Accents (Blue-Purple-Pink mapped cleanly to existing tokens)
val OneUiEmerald = Color(0xFF8B5CF6)
val OneUiEmeraldDeep = Color(0xFFFFFFFF)
val OneUiMint = Color(0xFFC4B5FD)
val OneUiSage = Color(0xFFE9D5FF)

// Sideload / FastbootD Vibrant Blue Accents
val OneUiCyan = Color(0xFF4F8CFF)
val OneUiCyanSurface = Color(0xFF162444)
val OneUiCyanBorder = Color.Transparent
val OneUiCyanDeep = Color(0xFFFFFFFF)

// Unified Danger Rose-Red Palette
val OneUiDangerRed = Color(0xFFFB7185)
val OneUiDangerBright = OneUiDangerRed
val OneUiDangerSurface = Color(0xFF2B1421)
val OneUiDangerActiveSurface = Color(0xFF3E182B)
val OneUiDangerBorder = Color.Transparent
val OneUiDangerBadge = Color(0xFF461A2F)

// Amber Notice Accents
val OneUiAmber = Color(0xFFFBBF24)
val OneUiAmberSurface = Color(0xFF2B2214)

// High-Contrast Readable Text Tokens
val OneUiTextPrimary = Color(0xFFF6F7FC)
val OneUiTextSecondary = Color(0xFFB4BED8)
val OneUiTextMuted = Color(0xFF7D88A8)

// Console & Progress Track Tokens
val OneUiTerminalBg = Color(0xFF0B0E1A)
val OneUiTrack = Color(0xFF272E4A)
