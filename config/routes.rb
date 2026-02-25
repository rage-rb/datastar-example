Rage.routes.draw do
  root to: "hello_world#index"
  get "hello-world", to: "hello_world#hello_world"
end
