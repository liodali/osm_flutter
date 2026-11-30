package hamza.dali.flutter_osm_plugin

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

class RestoredStateQueueTest {
    @Test
    fun `hands each view its state exactly once`() {
        val queue = RestoredStateQueue<String>()
        queue.offer(1, "a")
        queue.offer(2, "b")
        assertFalse(queue.isEmpty)
        assertEquals("a", queue.take(1))
        assertNull(queue.take(1))
        assertEquals("b", queue.take(2))
        assertTrue(queue.isEmpty)
    }

    @Test
    fun `the latest state for a view wins`() {
        val queue = RestoredStateQueue<String>()
        queue.offer(1, "old")
        queue.offer(1, "new")
        assertEquals("new", queue.take(1))
    }
}
