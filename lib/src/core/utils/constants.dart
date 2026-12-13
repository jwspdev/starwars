// ignore_for_file: constant_identifier_names

// endpoint
const String STAR_WARS_ENDPOINT = 'https://swapi.py4e.com/api/';

//paths
const String PEOPLE_PATH = 'people/';
const String STARSHIP_PATH = 'starships/';
const String VEHICLE_PATH = 'vehicles/';
const String FILM_PATH = 'films/';

const List<String> NAVIGATION_TABS = [
  'People',
  'Starship',
  'Vehicles',
  'Planets'
];

//local storage
const String APP_DATABASE = 'app_database.db';
const String PERSON_TABLE_NAME = 'person_table';
const String FILM_TABLE_NAME = 'film_table';

//images
const String _IMAGE_BUCKET =
    'https://firebasestorage.googleapis.com/v0/b/star-wars-project-deae7.appspot.com/o/';
const String _DEFAULT_IMAGE_TOKEN = '99bbd36a-e9b2-4244-b325-45e11ceadb9d';
const String _STARSHIP_IMAGE_TOKEN = '5a6f2555-4e54-46e2-a76a-309266bb0e97';

String buildImageUrl(String uniqueId,
        {String ext = 'jpeg', String token = _DEFAULT_IMAGE_TOKEN}) =>
    '$_IMAGE_BUCKET$uniqueId.$ext?alt=media&token=$token';

String buildStarshipImageUrl(String uniqueId) =>
    buildImageUrl(uniqueId, ext: 'png', token: _STARSHIP_IMAGE_TOKEN);
