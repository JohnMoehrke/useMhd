Instance:   ex-patient
InstanceOf: Patient
Title:      "Dummy Patient example"
Description: "Dummy patient example for completeness sake. No actual use of this resource other than an example target"
Usage: #example
//* identifier = urn:uuid:2.16.840.1.113883.4.349#MVI // MVI ICN VALUE WITH CHECKSUM>
// history - http://playgroundjungle.com/2018/02/origins-of-john-jacob-jingleheimer-schmidt.html
// wiki - https://en.wikipedia.org/wiki/John_Jacob_Jingleheimer_Schmidt
* meta.security = http://terminology.hl7.org/CodeSystem/v3-ActReason#HTEST
* name[+].use = #usual
* name[=].family = "Schmidt"
* name[=].given = "John"
* name[+].use = #old
* name[=].family = "Schnidt"
* name[=].given[+] = "John"
* name[=].given[+] = "Jacob"
* name[=].given[+] = "Jingle"
* name[=].given[+] = "Heimer"
* name[=].period.end = "1960"
* name[+].use = #official
* name[=].family = "Schmidt"
* name[=].given[+] = "John"
* name[=].given[+] = "Jacob"
* name[=].given[+] = "Jingleheimer"
* name[=].period.start = "1960-01-01"
* name[+].use = #nickname
* name[=].family = "Schmidt"
* name[=].given = "Jack"
* gender = #other
* birthDate = "1923-07-25"
* address.state = "WI"
* address.country = "USA"




Profile: ProfiledMHDDocumentReference
Parent: IHE.MHD.Comprehensive.DocumentReference
Id: profiled-mhd-documentreference
Title: "DocumentReference profiled for MHD Comprehensive DocumentReference"
Description: "A DocumentReference resource profiled for IHE MHD Comprehensive DocumentReference"
* status = #current



Instance:   ex-DocumentReferenceComprehensiveWithBinary
InstanceOf: ProfiledMHDDocumentReference
Title:      "Profiled MHD DocumentReference for Comprehensive fully filled metadata for a document in a Binary"
Description: "Example of a Comprehensive DocumentReference resource. 
- This is fully filled for all mandatory elements.
- This specifies a Document in a Binary."
Usage: #example
* meta.security = http://terminology.hl7.org/CodeSystem/v3-ActReason#HTEST
* identifier[entryUUID].system = "urn:ietf:rfc:3986"
* identifier[entryUUID].value = "urn:uuid:0c287d32-01e3-4d87-9953-91c59407eb21"
* identifier[entryUUID].use = #official
* status = #current
* content.attachment.contentType = #text/plain
* type = http://loinc.org#60591-5
* category = http://loinc.org#11369-6
* subject = Reference(Patient/ex-patient)
* date = 2020-02-01T23:50:50-05:00
* securityLabel = http://terminology.hl7.org/CodeSystem/v3-Confidentiality#R
* contained[0] = in-patient
* content.attachment.language = urn:ietf:bcp:47#en
* content.attachment.creation = 2020-02-01T23:50:50-05:00
* content.attachment.url = "Binary/ex-b-binary"
* content.attachment.title = "Hello World"
* content.attachment.contentType = #text/plain
* content.attachment.hash = "MGE0ZDU1YThkNzc4ZTUwMjJmYWI3MDE5NzdjNWQ4NDBiYmM0ODZkMA=="
* content.attachment.size = 11

/* R4 delta */
/*
* masterIdentifier.system = "urn:ietf:rfc:3986"
* masterIdentifier.value = "urn:oid:1.2.840.113556.1.8000.2554.58783.21864.3474.19410.44358.58254.41381.57340"
* context.facilityType = http://snomed.info/sct#82242000
* context.practiceSetting =  http://snomed.info/sct#408467006
* content.format = http://ihe.net/fhir/ihe.formatcode.fhir/CodeSystem/formatcode#urn:ihe:iti:xds-sd:text:2008
* context.sourcePatientInfo = Reference(in-patient)
*/

/* R5 delta */
* identifier[uniqueId].system = "urn:ietf:rfc:3986"
* identifier[uniqueId].value = "urn:oid:1.2.840.113556.1.8000.2554.58783.21864.3474.19410.44358.58254.41381.57340"
* identifier[uniqueId].use = #usual
* facilityType = http://snomed.info/sct#82242000
* practiceSetting =  http://snomed.info/sct#408467006
* content.profile.valueCoding = http://ihe.net/fhir/ihe.formatcode.fhir/CodeSystem/formatcode#urn:ihe:iti:xds-sd:text:2008
* extension[sourcePatient].valueReference  = Reference(in-patient)


Instance: ex-b-binary
InstanceOf: Binary
Title: "Example document that says: Hello World"
Description: "Example binary that holds just Hello World
- size 11
- hash 0a4d55a8d778e5022fab701977c5d840bbc486d0
- base64 of the hash MGE0ZDU1YThkNzc4ZTUwMjJmYWI3MDE5NzdjNWQ4NDBiYmM0ODZkMA=="
Usage: #example
* meta.security = http://terminology.hl7.org/CodeSystem/v3-ActReason#HTEST
* contentType = #text/plain
* data = "SGVsbG8gV29ybGQ="

Instance:   in-patient
InstanceOf: Patient
Title:      "Dummy inline Patient example"
Description: "Dummy inline patient example for completeness sake. No actual use of this resource other than an example target"
Usage: #inline


