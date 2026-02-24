extends Resource
class_name Conversation

@export var dialogue: Array[String]
@export var response: Array[String]
@export var sender: String

#if theres banraching narrative/ a question for the player to answer start at the ~

#if you want ot have multiple dialogue options:
#make a 3 long array with the quetion, repsonse 1, repsonse 2
