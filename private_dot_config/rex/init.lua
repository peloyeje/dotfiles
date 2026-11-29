-- Older Rex versions do not support program resume rules.
if rex.match and rex.match.uuid then
  rex.set("resume.trust.pi", {
    command = { "pi", "--session", rex.match.uuid },
  })
  rex.set("resume.trust.pi_readonly", {
    command = { "pi", "--session", rex.match.uuid, "-t", "read,grep,find,ls" },
  })
end
