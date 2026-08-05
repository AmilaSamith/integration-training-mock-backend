import ballerina/http;

listener http:Listener ep = check new http:Listener(8080);

service /support on ep {

    resource function post iam(@http:Payload json payload) returns SupportTicket {
        return {ticketId: "SRV-100521", status: "created", assignedGroup: "IAM-Support"};
    }
}
