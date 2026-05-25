
### METEOR Address components cluster vs HL7 FHIR Address datatype
The Aged Care Clinical Note Document is designed for systems that require reporting using AIHW Meteor codes, while the exchange medium, FHIR utilises HL7/NCTS codes. This implementation guide acknowledges AIHW Meteor codes as valid and important codes; hence the following mapping tables are provided between [METEOR Address components cluster 776938](https://meteor.aihw.gov.au/content/776938) and [HL7 FHIR Address datatype](https://hl7.org/fhir/R4/datatypes.html#Address). 

The METEOR address data elements are mapped to the equivalent data elements in the HL7 Address datatype. Where there is no equivalent data element, the more specific METEOR address components are mapped to HL7 Address line, rather than to the specific HL7 ISO-21090 address extensions. Significant work will need to be undertaken to map the AS 4846-2014 based METEOR specific address components to the ISO-21090 HL7 specific extensions and there will be some METEOR specific metadata items where there is no map at all to the [ISO-21090 HL7 extensions](https://hl7.org/fhir/extensions/extension-registry.html).

### Mapping of data elements from [METEOR Address components cluster](https://meteor.aihw.gov.au/content/776938) to [HL7 FHIR Address datatype](https://hl7.org/fhir/R4/datatypes.html#Address).

<table border="1" style="width: 100%; margin: auto; border-collapse: collapse;">
    <thead>
        <tr>
            <th style="width: 6%; text-align: center; vertical-align: middle;">METEOR Data Component Element Sequence Number</th>
            <th style="width: 10%; text-align: center; vertical-align: middle;">METEOR Data Element Name</th>
            <th style="width: 20%; text-align: center; vertical-align: middle;">METEOR Data Element Definition</th>
            <th style="width: 10%; text-align: center; vertical-align: middle;">METEOR Obligation</th>
            <th style="width: 6%; text-align: center; vertical-align: middle;">METEOR Max Occurs</th>  
            <th style="width: 10%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Relationship</th>                               
            <th style="width: 10%; text-align: center; vertical-align: middle;">FHIR Address Data type Code</th>
            <th style="width: 20%; text-align: center; vertical-align: middle;">FHIR Data Element Definition</th>
            <th style="width: 8%; text-align: center; vertical-align: middle;">FHIR Data Element Cardinality</th>                     
        </tr>
    </thead>
    <tbody>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429004">Address—building/complex sub-unit type, code AA[AA]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">Within a complex, an abbreviation used to distinguish the type of address found within a building/sub-complex or marina.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>  
            <td style="width: 10%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>           
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">2</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429012">Address—sub-dwelling unit number, identifier X[X(6)]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">A numeric identifier used to distinguish an address within a building/sub-complex or marina.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">1</td> 
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>                      
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This can be a unit designator, such as apartment number, suite number, or floor. There may be several unit designators in an address (e.g.,  Dutch "t.o." means "opposite to" for house boats located across the street facing houses).</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">3</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429016">Address—floor/level type, code A[AAA]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">An abbreviation, forming part of an address within a complex, used to distinguish the type of floor/level within a multi-storey building or sub-complex, as represented by a code.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>  
            <td style="width: 10%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>         
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">4</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429068">Address—level number, identifier X[XXXX]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">A number, forming part of the address within a complex, used to identify a floor or level of a multi-storey building/sub-complex.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>  
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>   
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>      
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This can be a unit designator, such as apartment number, suite number, or floor. There may be several unit designators in an address (e.g., Dutch "t.o." means "opposite to" for house boats located across the street facing houses).</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">5</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429404">Address—secondary complex name, text X[X(49)]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">The name associated with a building or area within a complex site, which forms part of the address, as represented by text.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>  
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>    
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">6</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429268">Address—complex road number 1, road number XXXXXX</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">An alphanumeric identifier of an address, or the start number for a ranged address, in the road or thoroughfare within a complex.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>  
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">7</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429268">Address—complex road number 2, road number XXXXXX</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">An alphanumeric identifier for the last number for a ranged address in the road or thoroughfare in which a complex is located.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>  
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">8</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429376">Address—complex road name, text X[X(44)]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">The name of the road/thoroughfare of an address within a complex, as represented by text.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">9</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429387">Address—complex road type, code AA[AA]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">An abbreviation used to distinguish the type of road or thoroughfare of an address within a complex.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">10</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429397">Address—complex road suffix, street suffix code A[A]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">An abbreviation representing the suffix of the road/thoroughfare of an address within a complex, as represented by a code.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">11</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429252">Address—address site name, text X[X(49)]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">The official place name or culturally accepted common usage name for an address site, as represented by text.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: %; text-align: center; vertical-align: middle;">12</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/430302">Address—location descriptor, text X[X(49)]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">A description of the location of an address relative to another physical site, as represented by text.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">13</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429586">Address—road number 1, road number XXXXXX</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">An alphanumeric identifier for an address or start number in a ranged address in a road or thoroughfare.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">14</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429594">Address—road number 2, road number XXXXXX</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">An alphanumeric identifier for the last number for a ranged address in the road or thoroughfare.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">15</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429543">Address—lot number, identifier X[XXXXX]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">The reference number, forming part of an address, allocated to a property for subdivision administration purposes prior to road numbering, as represented by an alphanumeric identifier.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">16</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429747">Address—road name, text X[X(44)]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">The name of the road or thoroughfare applicable to the address site or complex, as represented by text.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">streetName.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">17</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429840">Address—road type, code AA[AA]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">An abbreviation used to distinguish the type of road or thoroughfare applicable to the address site/complex</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">18</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429869">Address—road suffix, street suffix code A[A]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">The abbreviation used to represent a road or thoroughfare applicable to the address site or complex, as represented by a code.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">19</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/430096">Address—postal delivery service type identifier, code AA[A(9)]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">An identifier, forming part of an address, for the channel of postal delivery, as represented by a code.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">20</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/430107">Address—postal delivery number, identifier X[X(10)]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">An alphanumeric identifier, forming part of an address, used to identify the channel of postal delivery.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">21</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/430306">Address—postal delivery point identifier, identifier {N(8)}</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">A unique number created by Australia Post for an address.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">22</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429889">Address—suburb/town/locality name, text X[X(45)]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">The name of the locality/suburb of the address, as represented by text.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Mandatory</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Equivalent to</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.city">Address.city</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">The name of the city, town, suburb, village or other community or delivery center.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">0..1</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">23</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/722751">Address—Australian state/territory identifier, code AA[A]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">An identifier of the state or territory of an address, as represented by a code.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Equivalent to</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.state">Address.state</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">Sub-unit of a country with limited sovereignty in a federally organized country. A code may be used if codes are in common use (e.g. US 2 letter state codes).</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..1</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">24</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/611398">Address—Australian postcode, code (Postcode datafile) NNNN</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">The Australian numeric descriptor for a postal delivery area for an address.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Equivalent to</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.postalCode">Address.postalCode</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">A postal code designating a region defined by the postal service.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..1</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">25</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/659626">Address—country identifier, country code (SACC 2016) NNNN</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">The country component of an address, as represented by a code.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Equivalent to</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.country">Address.country</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">Country - a nation as commonly understood or generally accepted.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..1</td>
        </tr>
        <tr>
            <td style="width: 6%; text-align: center; vertical-align: middle;">26</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/594217">Address—address line, text X[X(179)]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">A composite of one or more standard address components, as represented by text.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>        
            <td style="width: 6%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Equivalent to</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.text">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">Specifies the entire address as it should be displayed e.g. on a postal label. This may be provided instead of or as well as the specific parts.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
        </tr>
    </tbody>
</table>



### HL7 FHIR Address datatype to METEOR Address components cluster


<table border="1" style="width: 100%; margin: auto; border-collapse: collapse;">
    <thead>
        <tr>
            <th style="width: 10%; text-align: center; vertical-align: middle;">FHIR Address Data type Code</th>
            <th style="width: 20%; text-align: center; vertical-align: middle;">FHIR Data Element Definition</th>
            <th style="width: 8%; text-align: center; vertical-align: middle;">FHIR Data Element Cardinality</th>   
            <th style="width: 10%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Relationship</th>            
            <th style="width: 6%; text-align: center; vertical-align: middle;">METEOR Data Component Element Sequence Number</th>
            <th style="width: 10%; text-align: center; vertical-align: middle;">METEOR Data Element Name</th>
            <th style="width: 20%; text-align: center; vertical-align: middle;">METEOR Data Element Definition</th>
            <th style="width: 10%; text-align: center; vertical-align: middle;">METEOR Obligation</th>
            <th style="width: 6%; text-align: center; vertical-align: middle;">METEOR Max Occurs</th>                                
        </tr>
    </thead>
    <tbody>
        <tr>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.use">Address.use</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">The purpose of this address.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..1</td>
            <td style="width: 10%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">No Map</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;"></td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;"></td>
            <td style="width: 10%; text-align: center; vertical-align: middle;"></td>
            <td style="width: 6%; text-align: center; vertical-align: middle;"></td>
        </tr>
        <tr>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.type">Address.type</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">Distinguishes between physical addresses (those you can visit) and mailing addresses (e.g. PO Boxes and care-of addresses). Most addresses are both.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..1</td>
            <td style="width: 10%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">No Map</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;"></td>
            <td style="width: 6%; text-align: left; vertical-align: middle;"></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;"></td>
            <td style="width: 10%; text-align: center; vertical-align: middle;"></td>
            <td style="width: 6%; text-align: center; vertical-align: middle;"></td>
        </tr>        
        <tr>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.text">Address.text</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">Specifies the entire address as it should be displayed e.g. on a postal label. This may be provided instead of or as well as the specific parts.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..1</td>
            <td style="width: 10%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">No Map</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;"></td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;"></td>
            <td style="width: 10%; text-align: center; vertical-align: middle;"></td>
            <td style="width: 6%; text-align: center; vertical-align: middle;"></td>
        </tr>
        <tr>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.line">Address.line</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">This component contains the house number, apartment number, street name, street direction, P.O. Box number, delivery hints, and similar address information.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..*</td>
            <td style="width: 10%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Part of</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">26</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/594217">Address—address line, text X[X(179)]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">A composite of one or more standard address components, as represented by text.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>
        </tr>        
        <tr>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.city">Address.city</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">The name of the city, town, suburb, village or other community or delivery center.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..1</td>
            <td style="width: 10%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Equivalent to</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">22</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/429889">Address—suburb/town/locality name, text X[X(45)]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">The name of the locality/suburb of the address, as represented by text.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Mandatory</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>
        </tr>           
        <tr>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.district">Address.district</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">The name of the administrative area (county).</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..1</td>
            <td style="width: 10%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">No Map</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;"></td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;"></td>
            <td style="width: 10%; text-align: center; vertical-align: middle;"></td>
            <td style="width: 6%; text-align: center; vertical-align: middle;"></td>
        </tr>    
        <tr>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.state">Address.state</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">Sub-unit of a country with limited sovereignty in a federally organized country. A code may be used if codes are in common use (e.g. US 2 letter state codes).</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..1</td>
            <td style="width: 10%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Equivalent to</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">23</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/722751">Address—Australian state/territory identifier, code AA[A]</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">An identifier of the state or territory of an address, as represented by a code.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>
        </tr>    
        <tr>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.postalCode">Address.postalCode</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">A postal code designating a region defined by the postal service.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..1</td>
            <td style="width: 10%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Equivalent to</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">24</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/611398">Address—Australian postcode, code (Postcode datafile) NNNN</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">The Australian numeric descriptor for a postal delivery area for an address.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>
        </tr>         
        <tr>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.country">Address.country</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">Country - a nation as commonly understood or generally accepted.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..1</td>
            <td style="width: 10%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">Equivalent to</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">25</td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://meteor.aihw.gov.au/content/659626">Address—country identifier, country code (SACC 2016) NNNN</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">The country component of an address, as represented by a code.</td>
            <td style="width: 10%; text-align: center; vertical-align: middle;">Conditional</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;">1</td>
        </tr>  
        <tr>
            <td style="width: 10%; text-align: left; vertical-align: middle;"><a href="https://hl7.org/fhir/datatypes-definitions.html#Address.period">Address.period</a></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;">Time period when address was/is in use.</td>
            <td style="width: 8%; text-align: center; vertical-align: middle;">0..1</td>
            <td style="width: 10%; text-align: center; vertical-align: middle; background-color: #f2f2f2;">No Map</td>
            <td style="width: 6%; text-align: center; vertical-align: middle;"></td>
            <td style="width: 10%; text-align: left; vertical-align: middle;"></td>
            <td style="width: 20%; text-align: center; vertical-align: middle;"></td>
            <td style="width: 10%; text-align: center; vertical-align: middle;"></td>
            <td style="width: 6%; text-align: center; vertical-align: middle;"></td>
        </tr>                         
    </tbody>
</table>


There is no METEOR data element for a complete address, therefore there is no METEOR equivalent to Address.text.
