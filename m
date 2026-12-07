Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.71.212.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669317;
	b=lIxPrR0yqQJkNG8aHVS2gK55bvgX8zLnEaBNqt2XZKPZz/RQnA5JG6jaHGqp03+kzso9
	 5Nh5RewaMaYb7ImkF5Ud+imGFVpPNNFDpKU++OS2rGJrlx2AqCfJqnLz3sIOkvYHC6yz4
	 u3rDg5Zny0WRsiANzkYbrKjSJo2Rt2JVRg14sTSeYzgUYoIV/5H2i9KH5R9B3Da7C78lU
	 gujVZxH1Uos+H3aGQxHU/ngb+Y/HDB3/RHjoQhQLPWnf+TFU6qrG/HY17YHOgz7YkYO5r
	 m+fijrnv1nNnSMb7fddEE9nRBb8KxZDNMUU5QzNiTfg1i+mg21AqW4/NhTO3Q1pKBrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669317;
	h=DMARC-Filter:DKIM-Signature:X-RG-SOPHOS:X-RG-VADE-SC:X-RG-VADE:
	 X-Originating-IP:X-RG-Env-Sender:X-RG-Rigid:X-RazorGate-Vade:
	 X-RazorGate-Vade-Verdict:X-RazorGate-Vade-Classification:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xo5dZwJM3wX3cOgB3NnJwYxnEN6Ft93sJKDrmaoCqXk=;
	b=41KzE+FzNxNAXbHowk5f1Qk6EfdrwKAe7aT+SODcUoKbx7VXTzabCUFNzdN5kbHHiOEA
	 Xjuv2uwApMI99QanL+mnIAQ9hRLnpbf3G2ZO6Msr+hMCnduiKomUXd3XComp0SPcN/tLF
	 YdwAPocqP8SAStPYP7G1PQPKoyOMQen/xAeR4NoCNlvBE8mMy+aDPxzBuoE5OtSROwmHP
	 PgR1bXPAq9GaZO+NiE8KjiKaE0Uq+hbVbbUR8+C0LLhfBAM9CRIW1Lqdd7dYmXOVo7fYL
	 yhIDfoc2oNWbhyrHVerZcQKw2mblSC1H3l8J2lzvrnhYG9k5Jp22ule6aPF26bbkMgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bell.net;
	spf=pass smtp.mailfrom=bell.net;
	dkim=pass header.d=bell.net header.i=@bell.net header.a=rsa-sha256 header.s=selector1 header.b=RyKxE0Z5;
	arc=none smtp.remote-ip=209.71.212.28
Received: from cmx-torrgo001.bell.net (mta-tor-001.bell.net [209.71.212.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0023B606A686
	for <linux-parisc@vger.kernel.org>; Mon,  7 Dec 2026 18:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0023B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bell.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bell.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bell.net header.i=@bell.net header.a=rsa-sha256 header.s=selector1 header.b=RyKxE0Z5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bell.net; s=selector1; t=1796669316; 
        bh=xo5dZwJM3wX3cOgB3NnJwYxnEN6Ft93sJKDrmaoCqXk=;
        h=Message-ID:Date:MIME-Version:Subject:From:To:References:In-Reply-To:Content-Type;
        b=RyKxE0Z53SD07AXozDCWByckO14g8e2RaOk7SNMrJhfoC9VnCUSDzjSK9DHrV6HrHtR8FFMnvXpVc3L+qBSOXyAn3avkF4k5f0xwhFIwurVHHhUysS8bT3SR5KE1caRUP6QF2GNUE8G3riB8uxpvUg00cTl7N3+M4b+iJZG9fBHJ/NQTNbYuspnez2sGTDuzklVpM2KH0BBvC+D5YFEsiMlLqeIf5GWe8fhrocJujWnlEIru4x2YV8gA3xjn8N3IY/8sl4VoHGnl9xzGJHkcXsW2P9Ouh43J/CZ1G/fKNavt4TiCENNXAE0qn2kGVn88n2Na4yAEfGj5ONt9z8rZLQ==
X-RG-SOPHOS: Clean
X-RG-VADE-SC: 0
X-RG-VADE: Clean
X-RG-Env-Sender: dave.anglin@bell.net
X-RG-Rigid: 6AE7633903CA954D
X-RazorGate-Vade: dmFkZTFSmlEoocIiixm/mR2vPLimL4f0Y4C8yeJ4gZiRRHRxdF8sY9d+dYeAYwjAprjKJNzz4LngtbLh5E5Ik8g0gnbIqOAkiRxARllLNYOSKYD8jyc8jZ43vqcNGnWyh4gq6je8ifK2nLmam2sxz51DbBorPhv+FO8qF04WJm5k+rmQvfKdkRl3OsD6a+mORocJv2wwbnr6VGXaMQAMou4+kbtQuzSc2Q1AjVU8wQhD7HSlMPsGW179Uf2PUnBEH6CdsPd3+Fu6B7JKt68wg8yOaw/YokVPLtuJUv7Fr/quYrmZWwjXVwXMzqv4BMccXR4YSZMPsOU2I9V9f43RMhKc/bDeIFaDj7ULl4ASh38MKc2XCvCk2VtjeSYglX9QAiHDIcPcqamvBqXkTiHvtB1yjCpD32yB2Z4eZ46Eac5LnG7VBdZ9LIUNgRouHrlSwkoHUc4y85SgYQpjkHZ4ycL64yBpGzI6QEMgC+PvnFhxylyyBPfgxZeF95ZRWNEvQrTeMJKo0W6tfO1DIkQN0zUT6nEgjDSYtZpHNtqwPCZEmbTCha6iqjdxcVkmxhqSJ9BYid7Z3KTsxl2p0ctJUXr52vswSri+DbXM3gVQXMLXx/sWldiad8OwfMhQHVlrAr6oCe+EwgpAfAsVt07NNcyykHoXZ4zz+/DBJ+0IlVm/b2ojtw
X-RazorGate-Vade-Verdict: clean 0
X-RazorGate-Vade-Classification: clean
Received: from [192.168.2.49] (70.52.161.120) by cmx-torrgo001.bell.net (authenticated as dave.anglin@bell.net)
        id 6AE7633903CA954D; Mon, 7 Dec 2026 13:48:25 -0500
Message-ID: <ad4dbf6a-606f-496c-9a3c-040dcf1f7400@bell.net>
Date: Mon, 7 Dec 2026 13:48:25 -0500
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [SPAM] [PATCH v2] parisc: Synchronize cr16 across CPUs on SMP
From: John David Anglin <dave.anglin@bell.net>
To: Matt Turner <mattst88@gmail.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org
References: <20261204-parisc-cr16-smp-v2-1-1e37fc62aae2@gmail.com>
 <2aadd861-2e85-4d42-ab13-209c0857a6eb@bell.net>
Content-Language: en-US
Autocrypt: addr=dave.anglin@bell.net; keydata=
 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
 T70V9SSrl2hiw38vRzsl
In-Reply-To: <2aadd861-2e85-4d42-ab13-209c0857a6eb@bell.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Matt,

Following up with some additional data points from both my rp3440 (with v2 applied) and a dual-socket PA-8800 C8000:

1. rp3440 (v6.18.66 + v2 patch):
After running for a while, ntpq has settled at a 1024s poll interval with an offset of ~0.08 ms and ~0.6 ms jitter
against time11.nrc.ca. Re-running my user-space cr16-off test confirms the per-CPU offsets stay tightly bounded at
the RTT noise floor (-76 ns to -156 ns across CPUs 1–3).

2. C8000 (2x 1 GHz PA-8800, rev 3.2, PDC Firmware 2.12):
I ran a quick HP-UX test program using mpctl(MPC_SETLWP) and mfctl %cr16 to check whether the raw cr16 counters on my
PA-8800 C8000 are synchronized out of reset:
Found 4 active CPUs (Reference SPU: 0)
SPU 1 vs SPU 0: offset = -134 ticks (-134.0 ns), min RTT = 942 ticks (0.9 us)
SPU 2 vs SPU 0: offset = -128 ticks (-128.0 ns), min RTT = 933 ticks (0.9 us)
SPU 3 vs SPU 0: offset = -125 ticks (-125.0 ns), min RTT = 940 ticks (0.9 us)

Interestingly, on this PA-8800 C8000 with PDC 2.12, all four cores are synchronized within ~130 ns—much like the rp3440,
and very different from the multi-second skew you saw on your PA-8900 C8000. So C8000s can apparently land in either state
depending on the processor modules or PDC version, which makes your per-CPU offset compensation in v2 the right approach
for handling both cases cleanly.

Your patch looks good to me.

Dave

On 2026-12-05 1:37 p.m., John David Anglin wrote:
> I tested this change on my r3440.  I integrated the change into linux v6.18.66.
> 
> As far as I can tell, this change mostly works and ntp syncs properly:
> ntpq> peers
>      remote           refid      st t when poll reach   delay   offset   jitter
> ===============================================================================
> +time11.nrc.ca   132.246.11.233   2 u   27   64  377  17.8180  -0.3944   0.2135
> +23.132.28.58    148.113.173.205  3 u   30   64  377   5.3938  -0.4543   0.2397
> -linuxgeneration 100.122.226.21   2 u   27   64  377   4.8668  -2.1911   0.8718
> -ip253.ip-142-4- 206.108.0.131    2 u   28   64  377   4.8164  -0.6811   0.2695
> *173-206-125-128 .GNSS.           1 u   23   64  377  13.2638  -0.5942   0.2417
> 
> This is what I see with dmesg:
> ...
> [    0.000000] clocksource: jiffies: mask: 0xffffffff max_cycles: 0xffffffff, max_idle_ns: 1911260446275000 ns
> [    0.000002] sched_clock: 64 bits at 800MHz, resolution 1ns, wraps every 4398046511103ns
> ...
> [    1.030490] cr16: CPU1 offset -96 cycles (reference CPU0, round trip 709 cycles)
> [    1.030806] cr16: CPU2 offset -159 cycles (reference CPU0, round trip 766 cycles)
> [    1.031281] cr16: CPU3 offset -104 cycles (reference CPU0, round trip 632 cycles)
> [    1.031523] clocksource: cr16: mask: 0xffffffffffffffff max_cycles: 0xb881c00724, max_idle_ns: 440795204253 ns
> [    1.032524] clocksource: Switched to clocksource cr16
> ...
> [   68.036409] systemd-journald[1031]: Time jumped backwards, rotating.
> 
> Time didn't jump backwards on second boot.
> 
> The only issue that I saw is the anacron service didn't stop on first shutdown:
> [  *** ] Job anacron.service/stop running (10min 12s / no limit)
> 
> Dave
> 
> On 2026-12-04 10:42 p.m., Matt Turner wrote:
>> Commit 340233dcc016 ("parisc: Mark cr16 clock unstable on all SMP
>> machines") stopped the kernel from using cr16 as its clocksource on SMP,
>> because the cr16 interval timers of different CPUs are not synchronized.
>> Commit b5ff52be8913 ("parisc: Convert to generic clockevents") dropped
>> that check, and on machines whose counters differ, time now jumps
>> backwards whenever a task moves to another CPU: systemd-journald keeps
>> rotating its journal with "Time jumped backwards".
>>
>> On a C8000 with two PA-8900s, the cr16 timers of the four CPUs differ by
>> 0.5 and 0.8 seconds between the cores of each processor and by up to 2.4
>> seconds across processors. Firmware does not align them. On an rp3440
>> they agree to within 1.3 microseconds, and marking cr16 unstable as
>> before would leave such machines on the jiffies clocksource, too coarse
>> for NTP to discipline the clock.
>>
>> Writing cr16 sets the interval timer comparator, not the counter, and a
>> CPU can read only its own cr16, so the counters can be neither aligned
>> nor shared. Instead, keep a per-CPU offset that the clocksource read
>> adds to cr16. Measure each CPU's offset against a reference CPU before
>> the clocksource is registered, when a CPU comes online, and again every
>> 60 seconds in case the counters drift apart. On a C8000 the measured
>> offsets change by less than 20 cycles over 100 minutes. The clocksource
>> is now registered from a device_initcall(), once the secondary CPUs are
>> up.
>>
>> The measurement is a ping-pong over a shared cache line with interrupts
>> disabled on both CPUs: the target CPU reads cr16, asks the reference CPU
>> for a timestamp, and reads cr16 again when the reply arrives. The reply
>> is assumed to have been taken halfway through the round trip, and the
>> round with the shortest round trip out of 64 wins.
>>
>> A CPU that comes back online uses its previous offset until it has been
>> measured again. On a C8000 the counter keeps running while the CPU is
>> offline, so that offset is still correct.
>>
>> sched_clock() and the clockevents keep using the raw counter: parisc
>> already marks sched_clock() unstable on SMP, and each CPU's clockevent
>> programs its own comparator.
>>
>> Fixes: b5ff52be8913 ("parisc: Convert to generic clockevents")
>> Signed-off-by: Matt Turner <mattst88@gmail.com>
>> ---
>> Changes in v2:
>> - Keep cr16 as the clocksource on SMP and align the CPUs' counters with
>>   a measured per-CPU offset, measured again on CPU online and every 60
>>   seconds, instead of marking cr16 unstable (Dave, Helge).
>> - C8000 firmware does not synchronize cr16 (Helge asked); HP-UX also
>>   keeps a per-CPU offset.
>> - Explain why the counters cannot be set from the TOD clock or shared
>>   between CPUs (Dave): writing cr16 sets the comparator, and a CPU can
>>   read only its own cr16.
>> - Correct the measured C8000 offsets in the commit message.
>> - Drop Cc: stable: the patch is too large for it, and v1 alone would
>>   have put machines with synchronized counters on jiffies.
>> - Tested on a C8000 (2x PA-8900): cr16 is the clocksource again, no
>>   backward steps in CLOCK_MONOTONIC across CPUs, offsets survive CPU
>>   offline/online, and systemd-timesyncd keeps the clock within 2 ms.
>> - Link to v1: https://patch.msgid.link/20261126-parisc-cr16-smp-v1-1-fb8e1f730eca@gmail.com
>> ---
>>  arch/parisc/kernel/time.c | 242 +++++++++++++++++++++++++++++++++++++++++++++-
>>  1 file changed, 238 insertions(+), 4 deletions(-)
>>
>> diff --git a/arch/parisc/kernel/time.c b/arch/parisc/kernel/time.c
>> index 71c9d5426995..59cd4f84fdc2 100644
>> --- a/arch/parisc/kernel/time.c
>> +++ b/arch/parisc/kernel/time.c
>> @@ -6,13 +6,19 @@
>>   * Copyright (C) 2024 Helge Deller <deller@gmx.de>
>>   */
>>  #include <linux/clockchips.h>
>> +#include <linux/cpu.h>
>> +#include <linux/cpuhotplug.h>
>>  #include <linux/delay.h>
>>  #include <linux/export.h>
>>  #include <linux/init.h>
>>  #include <linux/interrupt.h>
>>  #include <linux/kernel.h>
>> +#include <linux/mutex.h>
>> +#include <linux/percpu.h>
>>  #include <linux/sched_clock.h>
>> +#include <linux/smp.h>
>>  #include <linux/spinlock.h>
>> +#include <linux/workqueue.h>
>>  #include <linux/rtc.h>
>>  #include <linux/platform_device.h>
>>  #include <asm/processor.h>
>> @@ -199,9 +205,226 @@ static u64 notrace read_cr16_sched_clock(void)
>>  	return get_cycles();
>>  }
>>  
>> +#ifdef CONFIG_SMP
>> +/*
>> + * Firmware does not synchronize the CPUs' cr16 counters, and writing cr16
>> + * sets the comparator rather than the counter. Instead, keep a per-CPU
>> + * offset that aligns each CPU's cr16 with a reference CPU's, and measure it
>> + * again periodically. Only the clocksource applies it; sched_clock() and the
>> + * clockevents use the raw counter.
>> + */
>> +static DEFINE_PER_CPU(long, cr16_offset);
>> +
>> +static inline long cr16_this_cpu_offset(void)
>> +{
>> +	return __this_cpu_read(cr16_offset);
>> +}
>> +
>> +#define CR16_SYNC_ROUNDS	64
>> +#define CR16_RESYNC_INTERVAL	(60 * HZ)
>> +
>> +/*
>> + * One measurement at a time, serialized by cr16_sync_mutex. The target CPU
>> + * asks for a timestamp by setting @go, and the reference CPU replies with
>> + * its adjusted cr16 in @ref_time (never 0). The target takes the reply as
>> + * having been read halfway through its round trip and keeps the round with
>> + * the shortest round trip.
>> + *
>> + * Each flag is set with a release store and polled with an acquire load, so
>> + * that a CPU clearing @go or @ref_time for the next round, or writing
>> + * its new offset before @done, is seen to do so before the flag it then sets.
>> + */
>> +static struct {
>> +	unsigned long go;
>> +	unsigned long ref_time;
>> +	unsigned long done;
>> +	unsigned long rtt;
>> +} cr16_sync ____cacheline_aligned_in_smp;
>> +
>> +static DEFINE_MUTEX(cr16_sync_mutex);
>> +
>> +static void cr16_sync_target(void *unused)
>> +{
>> +	unsigned long t0, t1, tm, rtt;
>> +	unsigned long best_rtt = ULONG_MAX, best_mid = 0, best_tm = 0;
>> +	int i;
>> +
>> +	for (i = 0; i < CR16_SYNC_ROUNDS; i++) {
>> +		t0 = get_cycles();
>> +		/* Orders the clearing of @ref_time before the request. */
>> +		smp_store_release(&cr16_sync.go, 1);
>> +		/* Pairs with the release of @ref_time in cr16_sync_cpu(). */
>> +		while (!(tm = smp_load_acquire(&cr16_sync.ref_time)))
>> +			cpu_relax();
>> +		/* Do not let the read of cr16 pass the load above. */
>> +		mb();
>> +		t1 = get_cycles();
>> +		WRITE_ONCE(cr16_sync.ref_time, 0);
>> +
>> +		rtt = t1 - t0;
>> +		if (rtt < best_rtt) {
>> +			best_rtt = rtt;
>> +			best_mid = t0 + rtt / 2;
>> +			best_tm = tm;
>> +		}
>> +	}
>> +
>> +	cr16_sync.rtt = best_rtt;
>> +	__this_cpu_write(cr16_offset, best_tm - best_mid);
>> +
>> +	/* Publishes the results above; pairs with cr16_sync_cpu(). */
>> +	smp_store_release(&cr16_sync.done, 1);
>> +}
>> +
>> +static void cr16_sync_wait(unsigned long *flag)
>> +{
>> +	/* Pairs with the release of @flag in cr16_sync_target(). */
>> +	while (!smp_load_acquire(flag))
>> +		cpu_relax();
>> +}
>> +
>> +/*
>> + * Align @cpu's cr16 with this CPU's. Called with cr16_sync_mutex held, CPU
>> + * hotplug excluded and migration disabled.
>> + */
>> +static void cr16_sync_cpu(unsigned int cpu, bool verbose)
>> +{
>> +	long old = per_cpu(cr16_offset, cpu);
>> +	unsigned long flags, tm;
>> +	int i;
>> +
>> +	cr16_sync.go = 0;
>> +	cr16_sync.ref_time = 0;
>> +	cr16_sync.done = 0;
>> +
>> +	preempt_disable();
>> +	if (smp_call_function_single(cpu, cr16_sync_target, NULL, 0)) {
>> +		preempt_enable();
>> +		return;
>> +	}
>> +
>> +	/*
>> +	 * Wait for the first request with interrupts enabled: the target CPU
>> +	 * may be waiting for this one to answer an IPI before it can run
>> +	 * cr16_sync_target(). That only lengthens the first round trip.
>> +	 */
>> +	cr16_sync_wait(&cr16_sync.go);
>> +	local_irq_save(flags);
>> +	for (i = 0; i < CR16_SYNC_ROUNDS; i++) {
>> +		if (i)
>> +			cr16_sync_wait(&cr16_sync.go);
>> +		WRITE_ONCE(cr16_sync.go, 0);
>> +		/* Do not let the read of cr16 pass the load above. */
>> +		mb();
>> +		tm = get_cycles() + cr16_this_cpu_offset();
>> +		/* Orders the clearing of @go before the reply. */
>> +		smp_store_release(&cr16_sync.ref_time, tm ?: 1);
>> +	}
>> +	local_irq_restore(flags);
>> +
>> +	cr16_sync_wait(&cr16_sync.done);
>> +	preempt_enable();
>> +
>> +	if (verbose)
>> +		pr_info("cr16: CPU%u offset %ld cycles (reference CPU%u, round trip %lu cycles)\n",
>> +			cpu, per_cpu(cr16_offset, cpu), smp_processor_id(),
>> +			cr16_sync.rtt);
>> +	else
>> +		pr_debug("cr16: CPU%u adjusted by %ld cycles (round trip %lu cycles)\n",
>> +			 cpu, per_cpu(cr16_offset, cpu) - old, cr16_sync.rtt);
>> +}
>> +
>> +/* Align every online CPU's cr16 with this one's. Caller excludes hotplug. */
>> +static void cr16_sync_all(bool verbose)
>> +{
>> +	unsigned int cpu;
>> +
>> +	mutex_lock(&cr16_sync_mutex);
>> +	migrate_disable();
>> +	for_each_online_cpu(cpu) {
>> +		if (cpu != smp_processor_id())
>> +			cr16_sync_cpu(cpu, verbose);
>> +	}
>> +	migrate_enable();
>> +	mutex_unlock(&cr16_sync_mutex);
>> +}
>> +
>> +static void cr16_resync_fn(struct work_struct *work);
>> +static DECLARE_DELAYED_WORK(cr16_resync_work, cr16_resync_fn);
>> +
>> +static void cr16_resync_fn(struct work_struct *work)
>> +{
>> +	cpus_read_lock();
>> +	cr16_sync_all(false);
>> +	cpus_read_unlock();
>> +
>> +	schedule_delayed_work(&cr16_resync_work,
>> +			      round_jiffies_relative(CR16_RESYNC_INTERVAL));
>> +}
>> +
>> +static long cr16_sync_from(void *arg)
>> +{
>> +	unsigned int cpu = (unsigned long)arg;
>> +
>> +	mutex_lock(&cr16_sync_mutex);
>> +	migrate_disable();
>> +	cr16_sync_cpu(cpu, true);
>> +	migrate_enable();
>> +	mutex_unlock(&cr16_sync_mutex);
>> +
>> +	return 0;
>> +}
>> +
>> +/*
>> + * Runs on a CPU that has just come online, with hotplug excluded. Until it
>> + * does, that CPU's clocksource reads use the offset it had before.
>> + */
>> +static int cr16_cpu_online(unsigned int cpu)
>> +{
>> +	unsigned int other = cpumask_any_but(cpu_online_mask, cpu);
>> +
>> +	if (other < nr_cpu_ids)
>> +		work_on_cpu(other, cr16_sync_from, (void *)(unsigned long)cpu);
>> +
>> +	return 0;
>> +}
>> +
>> +static void __init cr16_sync_init(void)
>> +{
>> +	/* QEMU derives every vCPU's cr16 from the same host clock. */
>> +	if (running_on_qemu)
>> +		return;
>> +
>> +	cpus_read_lock();
>> +	cr16_sync_all(true);
>> +	cpuhp_setup_state_nocalls_cpuslocked(CPUHP_AP_ONLINE_DYN,
>> +					     "parisc/cr16:online",
>> +					     cr16_cpu_online, NULL);
>> +	cpus_read_unlock();
>> +
>> +	schedule_delayed_work(&cr16_resync_work,
>> +			      round_jiffies_relative(CR16_RESYNC_INTERVAL));
>> +}
>> +#else
>> +static inline long cr16_this_cpu_offset(void)
>> +{
>> +	return 0;
>> +}
>> +
>> +static inline void cr16_sync_init(void)
>> +{
>> +}
>> +#endif /* CONFIG_SMP */
>> +
>>  static u64 notrace read_cr16(struct clocksource *cs)
>>  {
>> -	return get_cycles();
>> +	u64 now;
>> +
>> +	preempt_disable_notrace();
>> +	now = get_cycles() + cr16_this_cpu_offset();
>> +	preempt_enable_notrace();
>> +
>> +	return now;
>>  }
>>  
>>  static struct clocksource clocksource_cr16 = {
>> @@ -229,7 +452,18 @@ void __init time_init(void)
>>  
>>  	/* check for free-running 64-bit platform counter */
>>  	parisc_find_64bit_counter();
>> -
>> -	/* register at clocksource framework */
>> -	clocksource_register_hz(&clocksource_cr16, cr16_clock_freq);
>>  }
>> +
>> +/*
>> + * Registered once the secondary CPUs are up, so that their cr16 offsets are
>> + * measured first.
>> + */
>> +static int __init init_cr16_clocksource(void)
>> +{
>> +	cr16_sync_init();
>> +
>> +	clocksource_register_hz(&clocksource_cr16, cr16_clock_freq);
>> +
>> +	return 0;
>> +}
>> +device_initcall(init_cr16_clocksource);
>>
>> ---
>> base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
>> change-id: 20261126-parisc-cr16-smp-c6327c4c178e
>>
>> Best regards,
>> --  
>> Matt Turner <mattst88@gmail.com>
> 
> 


-- 
John David Anglin  dave.anglin@bell.net
