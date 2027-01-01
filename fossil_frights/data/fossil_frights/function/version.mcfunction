#     #####################################################################
#     #                                                                   #
#     #  UPDATE VERSION FOR ALL EXTERNAL RELEASES, NO MATTER HOW MINOR    #
#     #                                                                   #
#     #####################################################################
#
# The version is displayed in game on a biplane in a shortened, playful format,
# not to be used for debugging. The long version is used for debugging and is displayed
# to users via the /trigger version command.
#
#
# Versioning is done in the format of MAJOR.MINOR.PATCHother+MODE-MCVERSION-SUFFIX, where:
# MAJOR = Full game release. 0.x.x = Pre-release/Beta, 1.x.x = Full release,
#         2.x.x = Rebuild game from the ground up.
#
# .MINOR = New content or update. Anything where players will notice a significant change
#         in the game, such as new features, items, modes, mechanics, etc.
#
# .PATCH = Bug fixes, minor changes, or other small updates. Players will likely
#         not notice these changes, and may be useful only to devs when
#         debugging.
#
# +MODE = (Optional) The mode of the game. This is used to differentiate between the base
#        game and any other modes that may be released, such as holiday/seasonal releases.
#        This will be a child of the main release (e.g. 1.0.9+Frightmas ...).
#
# -MODEPATCH = (Optional) If a mode is specified, this is incremented when a hotfix is needed
#             (e.g. 1.0.9+Frightmas-patch1 ...).
#
# -MCVERSION = The version of Minecraft the game is meant to be run on.

data modify storage fossil_frights:version version set value "1.1.0"
data modify storage fossil_frights:version longversion set value "1.1.0-26.4"

# Examples:
# 
# 1.0.6-26.2
# 1.0.7-26.3
# 1.0.8+Frightmas-26.3
# 1.0.8+Frightmas-patch1-26.3
# 1.0.9+Frightmas-26.4
