-- |
-- Module: Reflex.Vty.Theme
-- Description: Structured theme record for reflex-vty widgets
--
-- A 'Theme' is a record of 'Style's for each part of the UI. 'HasTheme' delivers
-- the ambient 'Theme' to widgets; 'localTheme' overrides it for a subtree.
module Reflex.Vty.Theme
  ( Theme (..)
  , defTheme
  , darkTheme
  , charmTheme
  , draculaTheme
  , nordTheme
  , zenburnTheme
  , gruvboxTheme
  , themeToAttr
  ) where

import Data.Default (Default (..))
import qualified Graphics.Vty as V
import Reflex (Behavior, Reflex)

import Reflex.Vty.Style

-- | A structured theme: one 'Style' per UI element.
data Theme = Theme
  { _theme_default :: Style
  , _theme_border :: Style
  , _theme_title :: Style
  , _theme_link :: Style
  , _theme_buttonFocused :: Style
  , _theme_buttonUnfocused :: Style
  , _theme_checkbox :: Style
  , _theme_textInput :: Style
  , _theme_textInputCursor :: Style
  , _theme_success :: Style
  -- ^ Something went well
  , _theme_warning :: Style
  -- ^ Something may be wrong
  , _theme_error :: Style
  -- ^ Something went wrong
  , _theme_info :: Style
  -- ^ Neutral news, such as something in progress
  , _theme_muted :: Style
  -- ^ Secondary text, such as comments, placeholders and hints
  , _theme_selection :: Style
  -- ^ Selected text, or a selected row: usually just a background
  }

instance Default Theme where
  def = defTheme

-- | The default theme: no text or background colors of its own, no transforms, links underlined. What colors it does
-- have, for titles, borders, success and so on, are the terminal's own, so they suit whatever background it has.
defTheme :: Theme
defTheme =
  Theme
    { _theme_default = def
    , _theme_border = withForeground brightBlack def
    , _theme_title = withForeground cyan . withBold $ def
    , _theme_link = withUnderline UnderlineSingle def
    , _theme_buttonFocused = withForeground cyan . withBold $ def
    , _theme_buttonUnfocused = withForeground cyan def
    , _theme_checkbox = def
    , _theme_textInput = def
    , _theme_textInputCursor = withReverse def
    , _theme_success = withForeground green def
    , _theme_warning = withForeground yellow def
    , _theme_error = withForeground red def
    , _theme_info = withForeground blue def
    , _theme_muted = withForeground brightBlack def
    , _theme_selection = withBackground brightBlack def
    }

-- | A dark-background theme matching the legacy @darkTheme :: V.Attr@.
darkTheme :: Theme
darkTheme =
  defTheme
    { _theme_default = withForeground green . withBackground black $ def
    , -- Distinct from the text, which is already green
      _theme_success = withForeground brightGreen def
    , -- Blue is hard to read on black
      _theme_info = withForeground cyan def
    }

-- | The Charm theme: indigo and fuchsia accents, after huh's @ThemeCharm@, on a dark background (which huh leaves to
-- the terminal).
charmTheme :: Theme
charmTheme =
  defTheme
    { _theme_default = withForeground (rgbColor 208 208 208) . withBackground (rgbColor 22 18 30) $ def
    , _theme_border = withForeground (rgbColor 68 68 68) def
    , _theme_title = withForeground (rgbColor 117 113 249) . withBold $ def
    , _theme_link = withForeground (rgbColor 247 128 226) . withUnderline UnderlineSingle $ def
    , _theme_buttonFocused = withForeground (rgbColor 255 253 245) . withBackground (rgbColor 247 128 226) $ def
    , _theme_buttonUnfocused = withForeground (rgbColor 208 208 208) . withBackground (rgbColor 58 58 58) $ def
    , _theme_textInputCursor = withReverse def
    , _theme_success = withForeground (rgbColor 2 191 135) def
    , -- huh has no yellow: this is the Charm palette's yellow-green
      _theme_warning = withForeground (rgbColor 236 253 101) def
    , _theme_error = withForeground (rgbColor 237 86 122) def
    , -- huh has no blue: this is its indigo, as for titles
      _theme_info = withForeground (rgbColor 117 113 249) def
    , _theme_muted = withForeground (rgbColor 118 118 118) def
    , _theme_selection = withBackground (rgbColor 58 58 58) def
    }

-- | The Dracula theme: orange/cyan/purple on a dark background.
draculaTheme :: Theme
draculaTheme =
  defTheme
    { _theme_default = withForeground (rgbColor 248 248 242) . withBackground (rgbColor 40 42 54) $ def
    , _theme_border = withForeground (rgbColor 98 114 164) def
    , _theme_title = withForeground (rgbColor 255 184 108) . withBold $ def
    , _theme_link = withForeground (rgbColor 139 233 253) . withUnderline UnderlineSingle $ def
    , _theme_buttonFocused = withForeground (rgbColor 189 147 249) . withBold $ def
    , _theme_buttonUnfocused = withForeground (rgbColor 248 248 242) def
    , _theme_textInputCursor = withReverse def
    , _theme_success = withForeground (rgbColor 80 250 123) def
    , -- The spec has red for warnings too: this is its yellow, as for the terminal
      _theme_warning = withForeground (rgbColor 241 250 140) def
    , _theme_error = withForeground (rgbColor 255 85 85) def
    , _theme_info = withForeground (rgbColor 139 233 253) def
    , _theme_muted = withForeground (rgbColor 98 114 164) def
    , _theme_selection = withBackground (rgbColor 68 71 90) def
    }

-- | The Nord theme: blues and cool greys on a dark slate background.
nordTheme :: Theme
nordTheme =
  defTheme
    { _theme_default = withForeground (rgbColor 216 222 233) . withBackground (rgbColor 46 52 64) $ def
    , _theme_border = withForeground (rgbColor 76 86 106) def
    , _theme_title = withForeground (rgbColor 136 192 208) . withBold $ def
    , _theme_link = withForeground (rgbColor 143 188 187) . withUnderline UnderlineSingle $ def
    , _theme_buttonFocused = withForeground (rgbColor 136 192 208) . withBold $ def
    , _theme_buttonUnfocused = withForeground (rgbColor 216 222 233) def
    , _theme_textInputCursor = withReverse def
    , _theme_success = withForeground (rgbColor 163 190 140) def
    , _theme_warning = withForeground (rgbColor 235 203 139) def
    , _theme_error = withForeground (rgbColor 191 97 106) def
    , _theme_info = withForeground (rgbColor 129 161 193) def
    , _theme_muted = withForeground (rgbColor 76 86 106) def
    , _theme_selection = withBackground (rgbColor 67 76 94) def
    }

-- | The Zenburn theme: muted greens and warm browns on a dark background.
zenburnTheme :: Theme
zenburnTheme =
  defTheme
    { _theme_default = withForeground (rgbColor 220 220 204) . withBackground (rgbColor 63 63 63) $ def
    , _theme_border = withForeground (rgbColor 111 111 111) def
    , _theme_title = withForeground (rgbColor 240 223 175) . withBold $ def
    , _theme_link = withForeground (rgbColor 240 223 175) . withUnderline UnderlineSingle $ def
    , _theme_buttonFocused = withForeground (rgbColor 240 223 175) . withBold $ def
    , _theme_buttonUnfocused = withForeground (rgbColor 220 220 204) def
    , _theme_textInputCursor = withReverse def
    , _theme_success = withForeground (rgbColor 127 159 127) def
    , _theme_warning = withForeground (rgbColor 223 175 143) def
    , _theme_error = withForeground (rgbColor 204 147 147) def
    , _theme_info = withForeground (rgbColor 140 208 211) def
    , _theme_muted = withForeground (rgbColor 152 152 144) def
    , _theme_selection = withBackground (rgbColor 43 43 43) def
    }

-- | The Gruvbox theme: warm earthy tones on a dark background.
gruvboxTheme :: Theme
gruvboxTheme =
  defTheme
    { _theme_default = withForeground (rgbColor 235 219 178) . withBackground (rgbColor 40 40 40) $ def
    , _theme_border = withForeground (rgbColor 102 92 84) def
    , _theme_title = withForeground (rgbColor 250 189 47) . withBold $ def
    , _theme_link = withForeground (rgbColor 131 165 152) . withUnderline UnderlineSingle $ def
    , _theme_buttonFocused = withForeground (rgbColor 214 93 14) . withBold $ def
    , _theme_buttonUnfocused = withForeground (rgbColor 235 219 178) def
    , _theme_textInputCursor = withReverse def
    , _theme_success = withForeground (rgbColor 184 187 38) def
    , _theme_warning = withForeground (rgbColor 250 189 47) def
    , _theme_error = withForeground (rgbColor 251 73 52) def
    , _theme_info = withForeground (rgbColor 131 165 152) def
    , _theme_muted = withForeground (rgbColor 146 131 116) def
    , _theme_selection = withBackground (rgbColor 102 92 84) def
    }

-- | Convenience: extract the ambient 'V.Attr' from the theme's
-- '_theme_default' 'Style'. Most widgets only need this.
themeToAttr :: Reflex t => Behavior t Theme -> Behavior t V.Attr
themeToAttr = fmap (flip applyAttr V.defAttr . _theme_default)
