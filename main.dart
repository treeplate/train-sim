class Train {
  Train(this.station);
  Station station;
  void go() {
    RailwayPart at = station;
    do {
      at = at.next();
    } while(at is! Station);
    station = at as Station;
  }
}

abstract class RailwayPart {
  RailwayPart next();
}

class Station extends RailwayPart {
  Station(this.north, this.id);
  final RailwayPart north;
  final dynamic id;
  RailwayPart next() => north;
  String toString() => "St.$id: $north";
}

class Track extends RailwayPart {
  Track(this.north, this.id);
  final RailwayPart north;
  final dynamic id;
  RailwayPart next() => north;
  String toString() => "$id: $north";
}

class Switch extends RailwayPart {
  Switch(this.a, this.b, this.id) {
    lookup[id] = this;
  }
  factory Switch.id(dynamic id) => lookup[id];
  final RailwayPart a;
  final RailwayPart b;
  bool aorb = true;
  void switchdir() => aorb =! aorb;
  static final Map<dynamic, Switch> lookup = {};
  final dynamic id;
  RailwayPart next() => aorb ? a : b;
  String toString() => "SW$id: (${next()}) | ${aorb ? b : a}";
}

class Looper extends RailwayPart {
  Looper(this.nextf, this.describe);
  final RailwayPart Function() nextf;
  RailwayPart next() => nextf();
  final bool describe;
  String toString() => describe ? "${next()}" : "back to ${(nextf() as dynamic).id}";
}

void main() {
  Station start;
  Station getStart() => start;
  start = Station(Switch(Station(Looper(getStart, false), "End"), Looper(getStart, false), "01"), "Start");   

  Train train = Train(start);
	print(train.station);
  train.go();
  print(train.station);
  train.go();
  print(train.station);
  Switch.id("01").switchdir();
  train.go();
  print(train.station);
}