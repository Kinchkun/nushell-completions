# use mise-extern "mise run"


def "complete_tasks" [] {
	mise tasks ls --json 
	| from json
	| each { |task| {
		description: $task.description,
		value: $task.name
	} }
}


# run mise tasks
export extern "mise run" [task:string@complete_tasks]
