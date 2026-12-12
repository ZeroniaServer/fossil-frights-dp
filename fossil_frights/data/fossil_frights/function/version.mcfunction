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
# MINOR = New content or update. Anything where players will notice a change
#         in the game, such as new features, items, modes, mechanics, etc.
#
# PATCH = Bug fixes, minor changes, or other small updates. Players will likely
#         not notice these changes, and may be useful only to devs when
#         debugging.
#
# other = Optional, used for minor changes that are felt not significant enough to be a patch,
#        but are still code changes. A super quick hotfix that may not appear in all releases,
#        used to know if something was actually updated in a release you don't have access to.
#        Denoted by a single letter, such as 1.0.6a, 1.0.6b, etc. If we get to z, we probably
#        did something wrong and should have made a patch instead.
#
# MODE = The mode of the game. This is used to differentiate between the base game
#       and any other modes that may be released, such as holiday/seasonal releases.
#
# MCVERSION = The version of Minecraft the game is meant to be run on.
#
# SUFFIX = Left empty for general public release. Only used for tailored
#         releases, such as to Realms, CubeKrowd, or anywhere else
#         where the game is being run distinctly in a specific environment.

data modify storage fossil_frights:version version set value "1.0.8"
data modify storage fossil_frights:version longversion set value "1.0.8+Frightmas-patch1-26.3"

# Examples:
#
# 1.0.7+FossilFrights-26.3-Realms
# 1.0.6+FossilFrights-26.2-CubeKrowd
# 1.0.6a+FossilFrights-26.2-CubeKrowd
# 1.0.8+Frightmas-26.3-CubeKrowd
# 1.0.8+Frightmas-26.3