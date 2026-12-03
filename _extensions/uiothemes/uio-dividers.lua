-- `## Part one {.red}` is the shorthand uio-xaringan.css established for a
-- section divider. A background-color set in CSS only paints the section box,
-- so the class is rewritten onto reveal's own background attribute, which is
-- painted full-bleed on a separate layer.

-- Both are profile colours the manual approves for white text: white on red
-- is 5.15:1 and on black 21:1, so AA holds at any size.
local DIVIDERS = {
  red = "#DD0000",
  black = "#000000",
}

function Header(el)
  if not quarto.doc.is_format("revealjs") then
    return el
  end

  for class, colour in pairs(DIVIDERS) do
    if el.classes:includes(class) then
      el.classes = el.classes:filter(function(c)
        return c ~= class
      end)
      el.attributes["background-color"] = colour
      el.attributes["data-uio-divider"] = class
    end
  end

  return el
end
