# Run as an own pet: tag it if it's at 2 hearts or less
execute store result score #hp bst_tmp run data get entity @s Health 10
execute if score #hp bst_tmp matches 1..40 run tag @s add kandy.bst_saved
