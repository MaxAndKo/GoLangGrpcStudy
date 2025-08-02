SERVER_DIRECTORY="../client/gen"
CLIENT_DIRECTORY="../server/gen"

if [ -d "$CLIENT_DIRECTORY" ]; then
  echo "Directory '$CLIENT_DIRECTORY' exists."
else
  mkdir $CLIENT_DIRECTORY
fi

protoc -I proto proto/sso/sso.proto --go_out=$CLIENT_DIRECTORY --go_opt=paths=source_relative --go-grpc_out=$CLIENT_DIRECTORY --go-grpc_opt=paths=source_relative

if [ -d "$SERVER_DIRECTORY" ]; then
  echo "Directory '/server/gen' exists."
else
  mkdir $SERVER_DIRECTORY
fi

protoc -I proto proto/sso/sso.proto --go_out=$SERVER_DIRECTORY --go_opt=paths=source_relative --go-grpc_out=$SERVER_DIRECTORY --go-grpc_opt=paths=source_relative