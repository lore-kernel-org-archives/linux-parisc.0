Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.71.212.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695617;
	b=2jVRygLqw1rcG2cMdY8Ff+bmDZkUNa2+tJWbMAqplSwBGRAapLXclM36jKfZhW8pMcjt
	 8pGOWqRZ1HffYZ8QBjT1br/7QXxFzvuZPVt59A3U7U5NwDlDBk4Jndno8ygnlE3KtUsa4
	 hguV2uzWX3jQaiZ4zhPPZ6z/VtdvQO+tfKZzUwkxoGrt+owWMOvCFmoXK4ijJlatBDJB0
	 clc1s6ys4m3v/3N9iRaa9DVebjpk6VddPta2TKpCkWQ1muXvd3/9vR3mAmUlG8s5Ht7C5
	 G7sWw1fiidp8p9r0qo2gx00SkyzJl/6LU6u3oDAoMhhEEeVWNz7H1Oijrju80K44tFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695617;
	h=DMARC-Filter:DKIM-Signature:X-RG-SOPHOS:X-RG-VADE-SC:X-RG-VADE:
	 X-Originating-IP:X-RG-Env-Sender:X-RG-Rigid:X-RazorGate-Vade:
	 X-RazorGate-Vade-Verdict:X-RazorGate-Vade-Classification:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3w2IQ//GKp98iGGgkfzR2jWC4vi1Wi/D2DblsRAy/Pw=;
	b=yXVeO9eQV9Wf6rs3gHSTtkkUwZGMVUeSqTjoahn4VqsauClGJ4GiYCLPkeevFyGxD0mY
	 IvD0VALJ8GUGbVHHrWPkLPs+LNzouZdgg0Po+/z2NAF0SS0oKt762NfhDtlaratV85nAT
	 +GkYKMVdTb171gX2s6GxeRMAZVrXTDRxNLZTBZpmndQQeJURRtvZ40WuyTrEn29Fll/WE
	 innjR9eS3rvxYsZd66AuAgXU3ozb/P4LY4SUEwhgGGvBNPKbPCeSNuopxE4ZWLzBX64vx
	 3p1czEI/+aW8uUdupVaeS8Knqk7agXQhlg1Ce0vrmiuLaXgeEo2kWOYjvPrSFYOleRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bell.net;
	spf=pass smtp.mailfrom=bell.net;
	dkim=pass header.d=bell.net header.i=@bell.net header.a=rsa-sha256 header.s=selector1 header.b="Y/2X8CnQ";
	arc=none smtp.remote-ip=209.71.212.28
Received: from cmx-torrgo002.bell.net (mta-tor-001.bell.net [209.71.212.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15ECC606A336;
	Sat, 19 Dec 2026 15:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15ECC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bell.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bell.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bell.net header.i=@bell.net header.a=rsa-sha256 header.s=selector1 header.b=Y/2X8CnQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bell.net; s=selector1; t=1797695616; 
        bh=3w2IQ//GKp98iGGgkfzR2jWC4vi1Wi/D2DblsRAy/Pw=;
        h=Message-ID:Date:MIME-Version:Subject:To:References:From:In-Reply-To:Content-Type;
        b=Y/2X8CnQp+XiOtq+nQO7z4fi39UTY4sTKjZEay5ZOhkGkIOOavxxyux3SaTggzhFP2famZoKlykm5n/pGHNHa5Mq5ltDMFXao0c7qzZjHkw1r1xWLEDNTn6wSSSXur6VijyJNrlmU5Yfc1X09dcBoTopjUZF5HhYGNKUmXOMVujhpl3ZSktFaKq8JmqjinXqXtoNd2X5Kg+PUD81iKkmT5xBoyXSOv/4efD/MCcveMmtTniHsbZ0RlxKgOqiFAIXk3VJlOjoV1MlYPK2XRJn6gKJrLRA/ECVtJVA/EtFFPP4z4e2OAGOjO4zZjvbcgwnUH3iVeBAC+PMqBJ2EGOWcw==
X-RG-SOPHOS: Clean
X-RG-VADE-SC: 0
X-RG-VADE: Clean
X-RG-Env-Sender: dave.anglin@bell.net
X-RG-Rigid: 6B1854BB01AC5A02
X-RazorGate-Vade: dmFkZTGvI3ve7XD0ptUpOS+dFWGPG8+Bjk6wpMl70hCES+yXmLHJjtJ0UiEAmHHg96rr/3LXZzf3ZeiM3+i78EF0qbM/1llb/FaiRDjdH6mNJz4AMcJtQLw+wyIhs8FfDlMNrzrq70caiGNs+JxW7Nc0y2Fe8/xSjOu9M1a1w8JAW1j05gGkun6/vjhwDrlfDPdnFGYlPRRQFSL+Npmwbfqbu7Y/4ALLQc2mzseeOoe2o8NWFnHN1MPTi78+KZhGXSg+GG0Q8/Yu7H/WbEWG1FTnCp4ne8EhcJSnAVmID4bBz53BktUuC3l6ArDxUdS0/ZUcB/sQa3HSneshvkamfY3uL1JJAxgY+4+FUgdOHKbGre9D2v9eFc4RW5lvKe7wNhkaaBMmP3FsfrqmGDUaOI8iyP/vku4FcxropquiCm/PvJC214qOG0X6QiSMD0xsZhvGO2D+AioDaSqbr3IFNDH6DZQZgTL2qjWZBXsK5zZk/qcODaz8pFSvpj0pcRSl4KSDTt26oK9DCKWd4S4OxcN4+TGan2OIS0O3YSG8inVXMi/gJXuP1E87si01K8W9tsb34EECm7OXSkTsCRKHtCbU/sf8Ntj5OwfBhU0Fql26RgZ3DugzgjAwa0VFIPx0yrf/hfLrT9kWINgJ1c2bud6g3ih/Vtl8oOpv9sz8FQg5NNkfdg
X-RazorGate-Vade-Verdict: clean 0
X-RazorGate-Vade-Classification: clean
Received: from [192.168.2.49] (142.126.193.26) by cmx-torrgo002.bell.net (authenticated as dave.anglin@bell.net)
        id 6B1854BB01AC5A02; Sat, 19 Dec 2026 10:53:11 -0500
Message-ID: <d4291a61-3c8b-4eee-ad56-f206328c1456@bell.net>
Date: Sat, 19 Dec 2026 10:53:11 -0500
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
Subject: Re: [PATCH v2 09/16] parisc: membarrier: Add full memory barrier in
 switch_mm()
To: Helge Deller <deller@gmx.de>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, linux-parisc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261127185822.158216-1-mathieu.desnoyers@efficios.com>
 <20261127185822.158216-10-mathieu.desnoyers@efficios.com>
 <1c275b4d-7a58-4053-939a-e0855c3d46cd@gmx.de>
From: John David Anglin <dave.anglin@bell.net>
Content-Language: en-US
Autocrypt: addr=dave.anglin@bell.net; keydata=
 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
 T70V9SSrl2hiw38vRzsl
In-Reply-To: <1c275b4d-7a58-4053-939a-e0855c3d46cd@gmx.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2026-12-18 6:33 p.m., Helge Deller wrote:
> On 11/27/26 19:58, Mathieu Desnoyers wrote:
>> The expedited membarrier commands need a full memory barrier after
>> the scheduler stores to rq->curr, before the CPU returns to
>> user-space. membarrier() skips the IPI to a CPU which it sees running
>> another mm. This barrier orders the user-space accesses of the
>> incoming thread after that check. See scenario (A) in
>> kernel/sched/membarrier.c.
>>
>> parisc has no dedicated barrier. It used to get it from
>> smp_store_release() in finish_task() and from spin_unlock() in
>> finish_lock_switch(). The first one issued a SYNC instruction. The
>> second one issued an LDCW instruction, which is strongly ordered.
>>
>> Both are ordered stores since v5.9:
>>
>>   - commit 157e9afcc4fa ("Revert "parisc: Revert "Release spinlocks
>>     using ordered store"""),
>>   - commit e96ebd589deb ("parisc: Implement __smp_store_release and
>>     __smp_load_acquire barriers").
>>
>> Linux runs with the PSW O bit clear. The PA-RISC 2.0 architecture
>> then allows plain loads and stores to be weakly ordered. It orders an
>> ordered store before a following ordered load, not before a following
>> plain load. So an ordered store is not a full barrier.
>>
>> Nothing else is a full barrier on a switch between two user
>> processes. switch_mm_irqs_off() only writes control and space
>> registers.
>>
>> The PA-RISC 2.0 manual lists the strongly ordered accesses: I/O
>> space, pages with the TLB U-bit set, LDCW, LDCD, the TLB purges and
>> SYNC. MTCTL, MTSP and RFI are not among them.
>>
>> This was found by reading the code and the architecture manual. On a
>> PA-RISC 2.0 SMP machine, a thread which is scheduled in would run
>> user-space code without the promised barrier. User-space would see a
>> memory ordering failure: the caller of an expedited membarrier command
>> would miss a recent store of that thread. PA-RISC 1.1 is strongly
>> ordered and not affected.
>>
>> Do as powerpc and riscv: add membarrier_arch_switch_mm() and call it
>> from switch_mm_irqs_off() when the mm changes. It issues smp_mb()
>> only when the next mm registered for an expedited command.
>>
>> Compile-tested only.
>>
>> Fixes: 157e9afcc4fa ("Revert "parisc: Revert "Release spinlocks using ordered store""")
>> Fixes: e96ebd589deb ("parisc: Implement __smp_store_release and __smp_load_acquire barriers")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
>> ---
>>   arch/parisc/Kconfig                   |  1 +
>>   arch/parisc/include/asm/membarrier.h  | 33 +++++++++++++++++++++++++++
>>   arch/parisc/include/asm/mmu_context.h |  2 ++
>>   3 files changed, 36 insertions(+)
>>   create mode 100644 arch/parisc/include/asm/membarrier.h
>>
>> diff --git a/arch/parisc/Kconfig b/arch/parisc/Kconfig
>> index 77f67028ad89..3d6b4cc8d6a5 100644
>> --- a/arch/parisc/Kconfig
>> +++ b/arch/parisc/Kconfig
>> @@ -13,6 +13,7 @@ config PARISC
>>       select ARCH_HAS_DMA_ALLOC if PA11
>>       select ARCH_HAS_DMA_OPS
>>       select ARCH_HAS_ELF_RANDOMIZE
>> +    select ARCH_HAS_MEMBARRIER_CALLBACKS
>>       select ARCH_HAS_STRICT_KERNEL_RWX
>>       select ARCH_HAS_STRICT_MODULE_RWX
>>       select ARCH_HAS_UBSAN
>> diff --git a/arch/parisc/include/asm/membarrier.h b/arch/parisc/include/asm/membarrier.h
>> new file mode 100644
>> index 000000000000..822dcadaf9bb
>> --- /dev/null
>> +++ b/arch/parisc/include/asm/membarrier.h
>> @@ -0,0 +1,33 @@
>> +/* SPDX-License-Identifier: GPL-2.0-only */
>> +#ifndef _ASM_PARISC_MEMBARRIER_H
>> +#define _ASM_PARISC_MEMBARRIER_H
>> +
>> +static inline void membarrier_arch_switch_mm(struct mm_struct *prev,
>> +                         struct mm_struct *next,
>> +                         struct task_struct *tsk)
>> +{
>> +    /*
>> +     * Only need the full barrier when switching between processes.
>> +     * Barrier when switching from kernel to userspace is not
>> +     * required here, given that it is implied by mmdrop(). Barrier
>> +     * when switching from userspace to kernel is not needed after
>> +     * store to rq->curr.
>> +     */
>> +    if (IS_ENABLED(CONFIG_SMP) &&
>> +        likely(!(atomic_read(&next->membarrier_state) &
> 
> atomic_read() on parisc uses a spinlock, implemented with ldcw (which syncs caches)
> and stopping interrupts.
> smp_mb() is just using one asm statement: "sync", to sync caches.
> 
> Thus, I would *assume* the atomic_read() is more heavy-weight than smp_mb()
> and that dropping atomic_read() and just staying with smp_mb()
> would be better.
> 
> I might be wrong though....
Both ldcw and sync are full memory barriers for loads and stores.  The sync insn is
more "heavy-weight" in that it also ensures ordering of cache flush and purge operations.
Ordered stores have release semantics, so it's possible for a following unordered load
or store to execute before the release store in a spinlock.  See table on page G-5 of
architecture manual.   One would need a ldcw or sync (smp_mb) in the release to ensure
that the instructions in the spinlock are executed before any following load or store.
This is PA 2.0 specific.  Loads and stores are strongly ordered in PA 1.x.

Dave
-- 
John David Anglin  dave.anglin@bell.net
