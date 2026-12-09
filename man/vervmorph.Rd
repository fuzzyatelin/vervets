\name{vervmorph}
\alias{vervmorph}
\docType{data}
\title{
Worldwide savanna monkey (\emph{Chlorocebus} spp.) body measures
}
\description{
The complete IVRC morphometic dataset documenting mass and various body measures for over 2,500 wild and captive vervet monkeys. These measurements are collected using the protocol (v.1.0; April 2009) developed by the Bones & Behavior Working Group.

The \emph{turner18} and \emph{turner97} datasets contain the same data but are subsetted to only contain those individual monkeys and columns unique to those analyses for replication purposes.
}
\usage{data("vervmorph")}
\format{
  A data frame with 2532 observations on the following 60 variables.
  \describe{
    \item{\code{animal_id}}{
    Animal IDs are unique IDs given to each sampled savanna monkey.

    To avoid replication of numbers, samples collected in Ethiopia in the 1970s and in South Africa prior to 2009 were given a prefix ("TT", for Trudy Turner). In those samples, population/group membership is delineated by the letter(s), with unique numbers for each individual within a given population/group.

    Subsequent collections in Kenya in the 1970s use the naming convention 'V' for vervet, 'K' for Kenya, 'A:D' for population, and then numbers 'XXXX', which are unique for each monkey.

    Collections by UCLA and afterwards use the naming convention 'V' for vervet, 'WW' a one-or-two-letter code indicating nation of origin, 'X' a one-letter code indicating a unique trapping location or population within country, and 'YZZZ' being a unique number assigned to each monkey wherein 'Y' is generally an indicator of a unique social group within a given trapping location.

    Monkey IDs from the St. Kitts Biomedical Research Foundation are prefaced with 'SKBRF' and followed by that monkey's colony ID from the Foundation, and wild-trapped monkeys from St. Kitts & Nevis are prefaced by 'VWP' and followed by a number '0:1' indicating island of origin, and then a unique number 'XXXX' assigned to each monkey.}
    \item{\code{retrap}}{Indicator regarding whether the record indicates an initial trapping event \code{0}, or a re-trapping of an already-recorded individual \code{1}. If only one record is required for each individual, we recommend filtering to include only \code{0}.}
    \item{\code{sex}}{Sex as estimated by genital inspection and/or presence of secondary sexual characteristics.}
    \item{\code{dental_age}}{Dental age category as estimated by eruption status of permanent adult dentition. See Table 2 in Turner et al., 2018 for a clear outline of which teeth indicate which age category.}
    \item{\code{age_chron_est}}{Estimated age, in months, based on mean estimated time of eruption for indicator teeth. See Table 2 in Turner et al., 2018 for associated ranges.}
    \item{\code{taxon}}{Currently accepted species or subspecies status, based on Groves 2001. These taxa are in dispute, and may be updated in subsequent package versions.}
    \item{\code{collection}}{An indicator regarding the funded collection period during which an animal was sampled.}
    \item{\code{group}}{Distinct social group individual animals are estimated to be a member of during time of collection.}
    \item{\code{region}}{This is a regional indicator midway between country and group. These may be based on geo-political divisions or rougher regional divisions based on local ecogeographic variation.}
    \item{\code{country}}{Country in which each monkey was trapped.}
    \item{\code{date}}{Date on which the monkey was trapped.}
    \item{\code{mass_kg}}{Body mass in kilograms as collected using a hanging or digital scale.}
    \item{\code{body_length}}{Body length in centimeters as measured using a tape measure from external occipital protuberance to the base of the tail.}
    \item{\code{head_tape}}{Sagittal head length as measured using a tape measure from glabella to opisthocranion.}
    \item{\code{tail}}{Tail length as measured using a tape measure from most prominent superior vertebra at cranial base of tail to caudal tip of tail. Note that tails are commonly wounded and may eventually break off at the wound site, leading to an artifically short length; broken tailes are usually either noted in the Comments.}
    \item{\code{upper_arm}}{Upper arm length in centimeters as measured using a tape measure from the middle of the proximal humerus to the proximal tip of the ulna.}
    \item{\code{lower_arm}}{Lower arm length in centimeters as measured using a tape measure from the proximal tip of the ulna to the distal tip of the ulna.}
    \item{\code{hand}}{Palmar hand length as measured using a tape measure from wrist to the tip of the third digit.}
    \item{\code{upper_leg}}{Upper leg length in centimeters as measured using a tape measure from the proximal tip of the greater trochanter of the femur to the lateral edge of the patella with knee fully bent.}
    \item{\code{lower_leg}}{Lower leg length in centimeters as measured using a tape measure from the upper bound of the distal femur at the knee to the edge of the foot.}
    \item{\code{foot}}{Foot length in centimeters as measured using a tape measure from the posterior-most edge of the palmar surface to the distal-most tip of the third phalanx.}
    \item{\code{body_breadth}}{Body breadth in centimeters as measured using a tape measure from the tip of the right third digit to tip of the left third digit with arms fully extended while supine}
    \item{\code{chest_girth}}{Maximum chest girth in centimeters as measured using a tape measure.}
    \item{\code{head_length}}{Sagittal head length in centimeters as measured using a spreading/outside calipers from glabella to opisthocranion.}
    \item{\code{head_breadth}}{Coronal head breadth in centimeters as measured using a spreading/outside calipers from euryon to euryon.}
    \item{\code{head_height}}{Head height in centimeters as measured using a spreading/outside calipers from left euryon to bregma.}
    \item{\code{shoulder_breadth}}{Breadth of shoulders as measured using a speading/outside calipers from proximal humerus to procimal humerus (at greater tuberosity) while supine, with shoulders pressed posteriorly.}
    \item{\code{biiliac_breadth}}{Bi-iliac breadth as measured using a spreading/outside calipers from most lateral/superior point on the ilium on each side.}
    \item{\code{knee_breadth}}{Knee breadth in centimeters as measured using a spreading/outside calipers lateromedially on the left distal femur.}
    \item{\code{elbow_breadth}}{Elbow breadth in centimeters as measured using a spreading/outside calipers lateromedially on the left distal humerus.}
    \item{\code{waist_circumference}}{Waist circumference in centimeters as measured at umbilicus using a tape measure.}
    \item{\code{upper_arm_circumference}}{Upper arm circumference in centimeters as measured at mid-biceps using a tape measure.}
    \item{\code{thigh_circumference}}{Thigh circumference in centimeters as measured at mid-thigh using a tape measure.}
    \item{\code{sternal_notch_to_pubic_symphysis}}{Distance between inferior margin of the sternal notch to the superior margin of the pubic symphysis in centimeters as measured using a tape measure.}
    \item{\code{canine_length}}{Length in millimeters of the left canine as measured using digital calipers from the gingival margin to the tip of the tooth. Broken/worn canines may be noted in Comments, in which case right may be measured. Deciduous or erupting canines are noted and generally not measured (i.e., marked 'NA').}
    \item{\code{secondigit_left}}{Length in millimeters of the second digit on the left hand as measured using digital calipers from the proximal digital margin with the palm to the palmar margin of the digit with the nail.}
    \item{\code{fourthdigit_left}}{Length in millimeters of the fourth digit on the left hand as measured using digital calipers from the proximal digital margin with the palm to the palmar margin of the digit with the nail.}
    \item{\code{secondigit_right}}{Length in millimeters of the second digit on the right hand as measured using digital calipers from the proximal digital margin with the palm to the palmar margin of the digit with the nail.}
    \item{\code{fourthdigit_right}}{Length in millimeters of the fourth digit on the right hand as measured using digital calipers from the proximal digital margin with the palm to the palmar margin of the digit with the nail.}
    \item{\code{sf_subscap}}{Skin fold thickness as measured in millimeters using a Lange caliper one centimeter below the distal scapular margin.}
    \item{\code{sf_aboveumbil}}{Skin fold thickness as measured in millimeters using a Lange caliper one centimeter above the umbilicus.}
    \item{\code{sf_belowumbil}}{Skin fold thickness as measured in millimeters using a Lange caliper one centimeter below the umbilicus.}
    \item{\code{sf_midbiceps}}{Skin fold thickness as measured in millimeters using a Lange caliper at the mid-biceps.}
    \item{\code{sf_suprailiac}}{Skin fold thickness as measured in millimeters using a Lange caliper one centimeter above the left superior iliac margin.}
    \item{\code{testis_volume}}{Testicular volume of the left testis in milliliters as measured using a Prader orchidometer.}
    \item{\code{penis_length}}{Length in centimeters using a tape measure of the maximal extent of the penis as measured inferiorly from the scrotal margin to the distal tip of the glans while suppressing the scrotum.}
    \item{\code{parity_status}}{Parity status as estimated from nipple length, generally remarked as \code{nulliparous}, \code{primiparous}, or \code{multiparous}; \code{parous} may be used if there is evidence of parity but no indication of extent. Generally, females in dental age categories 1-3 are assumed \code{nulliparous}.}
    \item{\code{bmi}}{Body-mass index calculated as \code{mass_kg}/\code{body_length}^2. Note that this is not directly comparable to human BMI, and should only be used to compare within this species.}
    \item{\code{morph_comments}}{Comments made on morphology, parity, and appearance at the time of measurement.}
    \item{\code{measurer}}{Initials of the IVRC team member who collected the body measurements.}
    \item{\code{long}}{Longitude of trapping location as measured in decimal degrees by GPS.}
    \item{\code{lat}}{Latitude of trapping location as measured in decimal degrees by GPS.}
    \item{\code{elevation}}{Elevation of GPS-measured trapping location in meters above sea level.}
    \item{\code{agri}}{Presence, \code{1}, or absence, \code{0}, of agricultural lands within group home range at time of trapping.}
    \item{\code{humfood}}{Presence, \code{1}, or absence, \code{0}, of accessible human foods within group home range at time of trapping.}
    \item{\code{rubbish}}{Presence, \code{1}, or absence, \code{0}, of garbage dumps or rubbish bins that potentially contain human food waste within group home range at time of trapping.}
    \item{\code{provision}}{Presence, \code{1}, or absence, \code{0}, of indirect or direct human provisioning with foods within group home range at time of trapping.}
    \item{\code{humact}}{Three-level scale of intensity of human activities within group home range at time of trapping: \code{High} \code{Low} \code{Moderate}.}
    \item{\code{hi_index}}{'Human Impact Index', measured as added total of items 'agri', 'humfood', 'rubbish', 'provision', and 'humact'.}
    \item{\code{hi_group}}{Binned values of item 'hi_index' into categories \code{High} \code{Low} \code{Moderate}, with external group \code{Captive}}
  }
}
\source{
Schmitt, C. A., Turner, T. R., Cramer, J. D., Lorenz, J., Grobler, J. P., Jolly, C. J., & Freimer, N. B. (2021). Worldwide savanna monkey (\emph{Chlorocebus} spp.) body measures. \url{https://datadryad.org/dataset/doi:10.5061/dryad.vt4b8gtss}
}
\references{
Turner, T. R., Schmitt, C. A., Cramer, J. D., Lorenz, J., Grobler, J. P., Jolly, C. J., & Freimer, N. B. (2018). Morphological variation in the genus \emph{Chlorocebus}: Ecogeographic and anthropogenically mediated variation in body mass, postcranial morphology, and growth. \emph{American Journal of Physical Anthropology} 166(3): 682-707. \url{https://doi.org/10.1002/ajpa.23459}

Turner, T. R., Anapol, F. & Jolly C. J. (1997). Growth, development, and sexual dimorphism in vervet monkeys (\emph{Cercopithecus aethiops}) at four sites in Kenya. \emph{American Journal of Physical Anthropology} 103: 19-35.

Schmitt, C. A., Rich, A. M., Parke, S. R., Blaszczyk, M. B., Cramer J. D., Freimer, N. B., Grobler, J. P., & Turner, T. R. (2020). Anthropogenic food enhancement alters the timing of maturational landmarks among wild savanna monkeys (\emph{Chlorocebus pygerythrus}). \emph{bioRxiv} \url{https://doi.org/10.1101/2020.04.18.048314}
}
\examples{
data(vervmorph)
str(vervmorph)
}
\keyword{datasets}
