
# get r project location
local.path<-rstudioapi::getActiveProject()

# file list 
project.directories<-c(
  "data",
  "scripts",
  "output"
)

# loop to make the folders
for (d in project.directories){
  dir.path<-file.path(local.path,d)
  
  dir.create(dir.path, recursive=TRUE, showWarnings=FALSE)
  
  # put a .gitkeep in each folder for now to make them show up on git
  if(length(list.files(dir.path,all.files=TRUE,no..=TRUE))==0){
    file.create(file.path(dir.path,".gitkeep"))
  }
}