<script setup lang="ts">
import { ref, onMounted } from 'vue'

import HelloWorld from './components/HelloWorld.vue'
import TheWelcome from './components/TheWelcome.vue'
import Box from './components/Box.vue'
import TheMouse from './components/TheMouse.vue'
import Mouse from './components/Mouse.vue'

const b1 = ref(null);
const b2 = ref(null);
const b3 = ref(null);
const b4 = ref(null);

const mouse = ref(null);

const positions = ['b1', 'b2', 'b3', 'b4'];
const currentPosition = ref(0);

const offset = ref({ x: 0, y: 0 }); // in pixels

function getNewPosition(oldPosition, positionsLength) {
  return (oldPosition >= (positionsLength - 1))
    ? 0
    : (oldPosition + 1);
}

function getLeftDelta(origin, item, includeWidthDiff = false) {
  const widthDiff = item.width - origin.width;
  const leftDelta = item.left - origin.left;

  return includeWidthDiff
    ? leftDelta + widthDiff
    : leftDelta;
}

function getTopDelta(origin, item, includeHeightDiff = false) {
  const heightDiff = item.height - origin.height;
  const topDelta = item.top - origin.top;

  return includeHeightDiff
    ? topDelta + heightDiff
    : topDelta;
}

function runaway() {
  const origin = mouse?.value?.$el?.getBoundingClientRect();

  const newPositionKey = getNewPosition(
    currentPosition.value,
    positions.length
  );
  currentPosition.value = newPositionKey;

  const newPosition = positions[newPositionKey];
  let includeWidthDiff = false;
  let includeHeightDiff = false;
  let boxRef;
  if (newPosition == 'b1') {
    boxRef = b1;
  } else if (newPosition == 'b2') {
    boxRef = b2;
    includeWidthDiff = true;
    // TODO: find a better solution than this
  } else if (newPosition == 'b3') {
    boxRef = b3;
    includeWidthDiff = true;
    includeHeightDiff = true;
  } else if (newPosition == 'b4') {
    boxRef = b4;
    includeHeightDiff = true;
  }
  const item = boxRef.value?.$el?.getBoundingClientRect();

  //console.log({ origin, item });
  const oldOffset = offset.value;
  const newOffset = {
    x: oldOffset.x + getLeftDelta(origin, item, includeWidthDiff),
    y: oldOffset.y + getTopDelta(origin, item, includeHeightDiff),
  };
  offset.value = newOffset;

}

</script>

<template>
  <header>
    <!--
    <img alt="Vue logo" class="logo" src="./assets/logo.svg" width="125" height="125" />
    -->

    <div class="wrapper">
    </div>
  </header>

  <main class="static h-full w-full">
    <!--
    <TheWelcome />
    -->
    <Box ref="b1" class="top-0 left-0">.</Box>
    <Box ref="b2" class="top-0 right-0">.</Box>
    <Box ref="b3" class="bottom-0 right-0">.</Box>
    <Box ref="b4" class="bottom-0 left-0">.</Box>
    <Mouse
      ref="mouse"
      width="100" height="100"
      @mouseover="runaway"
      class="
      transition-transform ease-out duration-500
      absolute top-0 left-0
      "
      :style="{ transform: `translate(${offset.x}px, ${offset.y}px)` }"
    />
    <!--
    <TheMouse
    />
    -->
  </main>
</template>

<style scoped>
header {
  line-height: 1.5;
}

.logo {
  display: block;
  margin: 0 auto 2rem;
}

@media (min-width: 1024px) {
  header {
    display: flex;
    place-items: center;
    padding-right: calc(var(--section-gap) / 2);
  }

  .logo {
    margin: 0 2rem 0 0;
  }

  header .wrapper {
    display: flex;
    place-items: flex-start;
    flex-wrap: wrap;
  }
}
</style>
