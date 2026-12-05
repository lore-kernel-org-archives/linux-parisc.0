Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442157;
	b=uv5HXFk6Mr02apH/bm1R8dKVH7HbraJGA5Todz3LCwtEbgHRFUwDYacCgeAFvMuJx3qc
	 X30ziIRxxgWS6t3vqP6RG9XmT91S4uhL0woiExuceJO3NAFfK3PQt35YWLuIf7dEs9Mwe
	 D4A1+mG3RwQUU3BdNI4eG8Dl421eoMr6a0tl+dpE2BRpDtUi+urJp9m7+AoN2fChIKOe8
	 GBktQJLyBKxNcJEM3yhG/WAVE7lIELbegPTiUBz1FxPtdfMXZJGQBysjgfNqcK7458DYu
	 7FTH8it+HT+byJZ7UwfkPSWdqSKlJBXth8YYCHQjJZkrJnk4976NPorHJfvHBs274UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=jadlSIbHEGWxs69mQe0nGoI7blmDlQil4Q+nJ+3pwlY=;
	b=Sbd+9jCbkaICxOp1VHimSAl+BMkS/bF+1yyr1VFdVMe5m/D2DFtyDcOKAiScWo55YOxx
	 C8fSZk5tKNi6oKqpuNAtWWwYAwJ0GSAROYRBvfStnGHRDLeJZegAqWAsKFleBFS4XypIE
	 n4Mn9sFBB62wVotyeWm7xPuZMEzYkcZdfkmAyvoGVGDcux4DtJ4x6EZuZPL7676XF1M2B
	 sc7KrOVLsjtrU94V+xfqgmGuBnYOvAltsFnsABa2Xuuti2jBevxzkuNVvKVrJzkL59ewi
	 YPI7J+5HPRdPINDW5p7zaCoedpzB1PinPCu25pcx1al8BwtyEn3VArdQWGrNBG2fHvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BacqvFvv;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40270606A322
	for <linux-parisc@vger.kernel.org>; Sat,  5 Dec 2026 03:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40270606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BacqvFvv
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b60552bebaso15416467b3.3
        for <linux-parisc@vger.kernel.org>; Fri, 04 Dec 2026 19:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442156; x=1797046956; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jadlSIbHEGWxs69mQe0nGoI7blmDlQil4Q+nJ+3pwlY=;
        b=BacqvFvvIRyah7dQgbA/O74PwPuqdbrC6+PqJYRu8CToYXydZOqmAOfUJ6tplf2z5u
         sYDI7SqK5iwsfDQ2Bktk2vUJDKQxYGzU5siMnEKGja92N0c4AYGgUf+lrOxli5yZGEL0
         j5KwFg0ZAqMuyvwIn3GYYu/vUDS1x7iyCJYkYLPVMHzvdKJ8yBO9QPe29EXF6a3e2u2p
         X6rsMqzT2z3llKl/iu5pBjY0fJi6vCAL3Ovyb/twaS5Nr3O3ZH0Wva23wLfN1G7nYSvr
         mjRLYgMabl7B+bYJAX+dMFzIKLouzWsiiMrAohadGJ2c7xDrEDMtcpeqYnlhICD7EF89
         JTgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442156; x=1797046956;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jadlSIbHEGWxs69mQe0nGoI7blmDlQil4Q+nJ+3pwlY=;
        b=YgOcom8mwgfCSvtxx5vN8q1enpJ9PPYmAEZm0CFw47G1fH4e7Pn/m0A/PBE1xUo1NX
         APQcIHeKNDKmv+PUwIAuMR5SRUzHzXhA+dN4OUHbxhKjmbRA1bcvTCD+6a8cWxUGkc3j
         OUT3WhkqWPJV2I9qIpmcE5X8D+X+aCCG1YiTpMLSI9U9TAHPLLdq54Fu6+hGyT0k5YnR
         u2aTZb2npLXsGfjk/p5X2a86G6ZAhklg3ZhdHtNl6nz6ox0+ejrJ/qIRTiCmBMBzcM6Q
         WyCLBwaeJJ1CpBpiDKrk6FJBZANeXTkA8yxKZ0EnQilUf4eB7FBx+3ylIUgHlKqCDslA
         qllw==
X-Gm-Message-State: AB4q+uGHl3tzsrtj3MSqordxnZ5jk/GXVirp3JCSVgxGs3iAP9ogF14g
	5MKlpoDCyGD0T2EqCucMmnYSWwW9c7CPoaEzg2jmk3qMPt7YKQXEFIE2
X-Gm-Gg: AZFdTZdAQ/lWv7yYGKFhF/TcP1cP2LjFxijPCOlY5kaDrt5W8+X9sNlQcv8BZWqtfI4
	tSarXsTpUCAXOxI2oXezvSVxcdHDSSHXHrRKPI0XubjMZSLBFzoHEh+nQJ9sAaADZq+RX3ARqST
	DkXJAbQDvFqYW3zNYuZcTFXdPDS16YQ2q1X7khcLYoKaa4w7jvuXIvHzlgbENpmLnHJ3lv/k2hE
	zQ2owv9NW6XxHKwuvtcn7+9sp2GxGN3T11C750wpOK2/Z+qA4FWQFa9fim9fMdPOi17iyPW29/D
	t0+V+XiXpkkFwVRqADM2MfCyc6Mic35zq3AsVeP9J+opTiw8XsT6KSZIdhldJGsrfjmsVTD5b7x
	nT4xoplmz9+hRSaPf+g/i3aN+l9sQ9+FGC1O1NbycCxH2qG8Pnq/jYP6xPzqlteQJvhJ1xRqgON
	lo7rEyvn8KfkZJRpFRt+IUCtz488/g6JhDnUX8qca3k/JWvMBFm9wnlBerf5dIHwFUrlEJbt3Gb
	aM76qddratSCS67KfWU71z17tewZz0UIon84r0APh1XGq7UaOViJVlYBumVGZvotUWpGC3pJlql
	iVDlPIKf5iGFahSu2i98EbpYepyB8V1QhjH7F03UPfxWskuKyoHMFKUCE7C5d4C2sUzDqzY7+jF
	ytghemvl7eXx4bXk8u/g3Tj1eVzCQ7NJGvSqLupSCUUU8/TcNJtm6AhuayPTsVd38W/+XK+t4ds
	GboTUBJ79Q4uvQ8yOK1Q==
X-Received: by 2002:a05:690c:f82:b0:8b3:be52:9836 with SMTP id 00721157ae682-8b660de6079mr24158567b3.54.1796442155972;
        Fri, 04 Dec 2026 19:42:35 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050d7sm18060717b3.5.2026.12.04.19.42.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:42:34 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Fri, 04 Dec 2026 22:42:33 -0500
Subject: [PATCH v2] parisc: Synchronize cr16 across CPUs on SMP
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-parisc-cr16-smp-v2-1-1e37fc62aae2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CQAxFr0K6toYOZiCuvIdhMdQCNSJkikRDu
 LuAa5cvef/9GUyiisE5mSHKpKb9cwV3SIDb8GwE9bYyuNR5IudxCFGNkSN5tG5A9pnL+cSUFwL
 raohS63svXssf26u6C49bZjNatbGPn/1yos37X58ICeuqEKrzLBUOl6YL+jhy30G5LMsXtmmb4
 MAAAAA=
X-Change-ID: 20261126-parisc-cr16-smp-c6327c4c178e
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, John David Anglin <dave.anglin@bell.net>, 
 Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=11328; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=vuYsyrEr0U0kjIqiVo5YzqoeXlnUgrFT6HhBk0VY0Vw=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKFOzQnLLA1mqW4vnDGhwfTprab8lX6HHEW2Z28q6Ex6
 oPSvLsJHR9ZGMS4GGaKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChYxQPkdNj0MgsLi5NLdJNKyhyyMsvSSzJzM8r1ssvSM0rSC/QS8tMK8nIyC8qTgUaoZeXWmL
 q6uhmZGhgYuloYeZk4Whq4uzsZOjk5ujo7OpkZGluYuBs6WjiamnOwMUpAHPN1qsMf6U6jP8ti+
 /9aXzqrZXlTbHXN/eu1byR5tjVP/9hH6Md13qG/wkqv5fZ1grMX1x3aNGLP6IStWvn7T/u3MScu
 YPxVxyfIycA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Commit 340233dcc016 ("parisc: Mark cr16 clock unstable on all SMP
machines") stopped the kernel from using cr16 as its clocksource on SMP,
because the cr16 interval timers of different CPUs are not synchronized.
Commit b5ff52be8913 ("parisc: Convert to generic clockevents") dropped
that check, and on machines whose counters differ, time now jumps
backwards whenever a task moves to another CPU: systemd-journald keeps
rotating its journal with "Time jumped backwards".

On a C8000 with two PA-8900s, the cr16 timers of the four CPUs differ by
0.5 and 0.8 seconds between the cores of each processor and by up to 2.4
seconds across processors. Firmware does not align them. On an rp3440
they agree to within 1.3 microseconds, and marking cr16 unstable as
before would leave such machines on the jiffies clocksource, too coarse
for NTP to discipline the clock.

Writing cr16 sets the interval timer comparator, not the counter, and a
CPU can read only its own cr16, so the counters can be neither aligned
nor shared. Instead, keep a per-CPU offset that the clocksource read
adds to cr16. Measure each CPU's offset against a reference CPU before
the clocksource is registered, when a CPU comes online, and again every
60 seconds in case the counters drift apart. On a C8000 the measured
offsets change by less than 20 cycles over 100 minutes. The clocksource
is now registered from a device_initcall(), once the secondary CPUs are
up.

The measurement is a ping-pong over a shared cache line with interrupts
disabled on both CPUs: the target CPU reads cr16, asks the reference CPU
for a timestamp, and reads cr16 again when the reply arrives. The reply
is assumed to have been taken halfway through the round trip, and the
round with the shortest round trip out of 64 wins.

A CPU that comes back online uses its previous offset until it has been
measured again. On a C8000 the counter keeps running while the CPU is
offline, so that offset is still correct.

sched_clock() and the clockevents keep using the raw counter: parisc
already marks sched_clock() unstable on SMP, and each CPU's clockevent
programs its own comparator.

Fixes: b5ff52be8913 ("parisc: Convert to generic clockevents")
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Changes in v2:
- Keep cr16 as the clocksource on SMP and align the CPUs' counters with
  a measured per-CPU offset, measured again on CPU online and every 60
  seconds, instead of marking cr16 unstable (Dave, Helge).
- C8000 firmware does not synchronize cr16 (Helge asked); HP-UX also
  keeps a per-CPU offset.
- Explain why the counters cannot be set from the TOD clock or shared
  between CPUs (Dave): writing cr16 sets the comparator, and a CPU can
  read only its own cr16.
- Correct the measured C8000 offsets in the commit message.
- Drop Cc: stable: the patch is too large for it, and v1 alone would
  have put machines with synchronized counters on jiffies.
- Tested on a C8000 (2x PA-8900): cr16 is the clocksource again, no
  backward steps in CLOCK_MONOTONIC across CPUs, offsets survive CPU
  offline/online, and systemd-timesyncd keeps the clock within 2 ms.
- Link to v1: https://patch.msgid.link/20261126-parisc-cr16-smp-v1-1-fb8e1f730eca@gmail.com
---
 arch/parisc/kernel/time.c | 242 +++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 238 insertions(+), 4 deletions(-)

diff --git a/arch/parisc/kernel/time.c b/arch/parisc/kernel/time.c
index 71c9d5426995..59cd4f84fdc2 100644
--- a/arch/parisc/kernel/time.c
+++ b/arch/parisc/kernel/time.c
@@ -6,13 +6,19 @@
  * Copyright (C) 2024 Helge Deller <deller@gmx.de>
  */
 #include <linux/clockchips.h>
+#include <linux/cpu.h>
+#include <linux/cpuhotplug.h>
 #include <linux/delay.h>
 #include <linux/export.h>
 #include <linux/init.h>
 #include <linux/interrupt.h>
 #include <linux/kernel.h>
+#include <linux/mutex.h>
+#include <linux/percpu.h>
 #include <linux/sched_clock.h>
+#include <linux/smp.h>
 #include <linux/spinlock.h>
+#include <linux/workqueue.h>
 #include <linux/rtc.h>
 #include <linux/platform_device.h>
 #include <asm/processor.h>
@@ -199,9 +205,226 @@ static u64 notrace read_cr16_sched_clock(void)
 	return get_cycles();
 }
 
+#ifdef CONFIG_SMP
+/*
+ * Firmware does not synchronize the CPUs' cr16 counters, and writing cr16
+ * sets the comparator rather than the counter. Instead, keep a per-CPU
+ * offset that aligns each CPU's cr16 with a reference CPU's, and measure it
+ * again periodically. Only the clocksource applies it; sched_clock() and the
+ * clockevents use the raw counter.
+ */
+static DEFINE_PER_CPU(long, cr16_offset);
+
+static inline long cr16_this_cpu_offset(void)
+{
+	return __this_cpu_read(cr16_offset);
+}
+
+#define CR16_SYNC_ROUNDS	64
+#define CR16_RESYNC_INTERVAL	(60 * HZ)
+
+/*
+ * One measurement at a time, serialized by cr16_sync_mutex. The target CPU
+ * asks for a timestamp by setting @go, and the reference CPU replies with
+ * its adjusted cr16 in @ref_time (never 0). The target takes the reply as
+ * having been read halfway through its round trip and keeps the round with
+ * the shortest round trip.
+ *
+ * Each flag is set with a release store and polled with an acquire load, so
+ * that a CPU clearing @go or @ref_time for the next round, or writing
+ * its new offset before @done, is seen to do so before the flag it then sets.
+ */
+static struct {
+	unsigned long go;
+	unsigned long ref_time;
+	unsigned long done;
+	unsigned long rtt;
+} cr16_sync ____cacheline_aligned_in_smp;
+
+static DEFINE_MUTEX(cr16_sync_mutex);
+
+static void cr16_sync_target(void *unused)
+{
+	unsigned long t0, t1, tm, rtt;
+	unsigned long best_rtt = ULONG_MAX, best_mid = 0, best_tm = 0;
+	int i;
+
+	for (i = 0; i < CR16_SYNC_ROUNDS; i++) {
+		t0 = get_cycles();
+		/* Orders the clearing of @ref_time before the request. */
+		smp_store_release(&cr16_sync.go, 1);
+		/* Pairs with the release of @ref_time in cr16_sync_cpu(). */
+		while (!(tm = smp_load_acquire(&cr16_sync.ref_time)))
+			cpu_relax();
+		/* Do not let the read of cr16 pass the load above. */
+		mb();
+		t1 = get_cycles();
+		WRITE_ONCE(cr16_sync.ref_time, 0);
+
+		rtt = t1 - t0;
+		if (rtt < best_rtt) {
+			best_rtt = rtt;
+			best_mid = t0 + rtt / 2;
+			best_tm = tm;
+		}
+	}
+
+	cr16_sync.rtt = best_rtt;
+	__this_cpu_write(cr16_offset, best_tm - best_mid);
+
+	/* Publishes the results above; pairs with cr16_sync_cpu(). */
+	smp_store_release(&cr16_sync.done, 1);
+}
+
+static void cr16_sync_wait(unsigned long *flag)
+{
+	/* Pairs with the release of @flag in cr16_sync_target(). */
+	while (!smp_load_acquire(flag))
+		cpu_relax();
+}
+
+/*
+ * Align @cpu's cr16 with this CPU's. Called with cr16_sync_mutex held, CPU
+ * hotplug excluded and migration disabled.
+ */
+static void cr16_sync_cpu(unsigned int cpu, bool verbose)
+{
+	long old = per_cpu(cr16_offset, cpu);
+	unsigned long flags, tm;
+	int i;
+
+	cr16_sync.go = 0;
+	cr16_sync.ref_time = 0;
+	cr16_sync.done = 0;
+
+	preempt_disable();
+	if (smp_call_function_single(cpu, cr16_sync_target, NULL, 0)) {
+		preempt_enable();
+		return;
+	}
+
+	/*
+	 * Wait for the first request with interrupts enabled: the target CPU
+	 * may be waiting for this one to answer an IPI before it can run
+	 * cr16_sync_target(). That only lengthens the first round trip.
+	 */
+	cr16_sync_wait(&cr16_sync.go);
+	local_irq_save(flags);
+	for (i = 0; i < CR16_SYNC_ROUNDS; i++) {
+		if (i)
+			cr16_sync_wait(&cr16_sync.go);
+		WRITE_ONCE(cr16_sync.go, 0);
+		/* Do not let the read of cr16 pass the load above. */
+		mb();
+		tm = get_cycles() + cr16_this_cpu_offset();
+		/* Orders the clearing of @go before the reply. */
+		smp_store_release(&cr16_sync.ref_time, tm ?: 1);
+	}
+	local_irq_restore(flags);
+
+	cr16_sync_wait(&cr16_sync.done);
+	preempt_enable();
+
+	if (verbose)
+		pr_info("cr16: CPU%u offset %ld cycles (reference CPU%u, round trip %lu cycles)\n",
+			cpu, per_cpu(cr16_offset, cpu), smp_processor_id(),
+			cr16_sync.rtt);
+	else
+		pr_debug("cr16: CPU%u adjusted by %ld cycles (round trip %lu cycles)\n",
+			 cpu, per_cpu(cr16_offset, cpu) - old, cr16_sync.rtt);
+}
+
+/* Align every online CPU's cr16 with this one's. Caller excludes hotplug. */
+static void cr16_sync_all(bool verbose)
+{
+	unsigned int cpu;
+
+	mutex_lock(&cr16_sync_mutex);
+	migrate_disable();
+	for_each_online_cpu(cpu) {
+		if (cpu != smp_processor_id())
+			cr16_sync_cpu(cpu, verbose);
+	}
+	migrate_enable();
+	mutex_unlock(&cr16_sync_mutex);
+}
+
+static void cr16_resync_fn(struct work_struct *work);
+static DECLARE_DELAYED_WORK(cr16_resync_work, cr16_resync_fn);
+
+static void cr16_resync_fn(struct work_struct *work)
+{
+	cpus_read_lock();
+	cr16_sync_all(false);
+	cpus_read_unlock();
+
+	schedule_delayed_work(&cr16_resync_work,
+			      round_jiffies_relative(CR16_RESYNC_INTERVAL));
+}
+
+static long cr16_sync_from(void *arg)
+{
+	unsigned int cpu = (unsigned long)arg;
+
+	mutex_lock(&cr16_sync_mutex);
+	migrate_disable();
+	cr16_sync_cpu(cpu, true);
+	migrate_enable();
+	mutex_unlock(&cr16_sync_mutex);
+
+	return 0;
+}
+
+/*
+ * Runs on a CPU that has just come online, with hotplug excluded. Until it
+ * does, that CPU's clocksource reads use the offset it had before.
+ */
+static int cr16_cpu_online(unsigned int cpu)
+{
+	unsigned int other = cpumask_any_but(cpu_online_mask, cpu);
+
+	if (other < nr_cpu_ids)
+		work_on_cpu(other, cr16_sync_from, (void *)(unsigned long)cpu);
+
+	return 0;
+}
+
+static void __init cr16_sync_init(void)
+{
+	/* QEMU derives every vCPU's cr16 from the same host clock. */
+	if (running_on_qemu)
+		return;
+
+	cpus_read_lock();
+	cr16_sync_all(true);
+	cpuhp_setup_state_nocalls_cpuslocked(CPUHP_AP_ONLINE_DYN,
+					     "parisc/cr16:online",
+					     cr16_cpu_online, NULL);
+	cpus_read_unlock();
+
+	schedule_delayed_work(&cr16_resync_work,
+			      round_jiffies_relative(CR16_RESYNC_INTERVAL));
+}
+#else
+static inline long cr16_this_cpu_offset(void)
+{
+	return 0;
+}
+
+static inline void cr16_sync_init(void)
+{
+}
+#endif /* CONFIG_SMP */
+
 static u64 notrace read_cr16(struct clocksource *cs)
 {
-	return get_cycles();
+	u64 now;
+
+	preempt_disable_notrace();
+	now = get_cycles() + cr16_this_cpu_offset();
+	preempt_enable_notrace();
+
+	return now;
 }
 
 static struct clocksource clocksource_cr16 = {
@@ -229,7 +452,18 @@ void __init time_init(void)
 
 	/* check for free-running 64-bit platform counter */
 	parisc_find_64bit_counter();
-
-	/* register at clocksource framework */
-	clocksource_register_hz(&clocksource_cr16, cr16_clock_freq);
 }
+
+/*
+ * Registered once the secondary CPUs are up, so that their cr16 offsets are
+ * measured first.
+ */
+static int __init init_cr16_clocksource(void)
+{
+	cr16_sync_init();
+
+	clocksource_register_hz(&clocksource_cr16, cr16_clock_freq);
+
+	return 0;
+}
+device_initcall(init_cr16_clocksource);

---
base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
change-id: 20261126-parisc-cr16-smp-c6327c4c178e

Best regards,
--  
Matt Turner <mattst88@gmail.com>

