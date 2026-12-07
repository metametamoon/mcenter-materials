#import "topic-lib.typ": *
#import "topics/all-topics.typ": all-topics
#show: conf
#collection-mode.update(true)

#include "1.typ"
#include "2.typ"

#pagebreak()
#align(center, heading(level: 1)[Topic status])
#for t in all-topics {
  topic-status(t)
}
