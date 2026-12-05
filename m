Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442139;
	b=P41XMjXy6TlR/P/l9LIRimVSvKP+NzCYY2hsytlOyCR/9X/Bf/6Uv6Eos3U/fbDKuTtL
	 wQwkxrTwpKczC6E+0/sLalc5LHDEvJ5g48TQagOSTNaCI9scJDe6gHuqJf3DXWzr9qHBQ
	 w7/MCpaYJlVLop4JIpwS9wygh5IBU5GUGfxHQSgO6iR87y1q42g5w9Ueos1TLkd4Cmjbe
	 NVzhuris/23mXfXWgVAhDH4F2eFX71leHNMbQoQyksAAdbqGI4bqhddkERvRzRxBbxIbl
	 HOgu5EAptrrpuKBhsRwQo7KKpBNSczOeuOGEqK1RJZ5Crid3FGPfUO0vnld9i8NenmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442139;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=V8TLdqgCGP7YAMDtmOYRrsVizyenfOrZPJfedKyJbnQ=;
	b=IcKhjdiG+Qp+4gcldutjJTMQ6rPIKAiMlO63IQK2juzrsLw691X9Q7xwZVGc2jyT3nSC
	 bhoL4lhiq5GvDG0N6h3jXD2KzJfaOVkHskqg2rwOPzqf+5EVEgK8A1tHQkjNOmIC5Rzol
	 9mUgeoWOl4FS/jIUCHtSrRo2VhjK2iOc1Swr7Tpga06SZ9tpMfa5ATvK6sS8pnzh4uhkE
	 QQmg4eJgsA4/f06dWUJeBFVIOwdcNjCmBuINwP9uSeIhnkhCS4hvTv4dk8D9RwNXa5eGg
	 zr3gV7HG1BpcirkhyPpxQpGkYfa+3EbbCTddMoxUDyByc6RyJ5/nDJQ+Gc2WbfGg1MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rFWcdzk5;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60198606A32D
	for <linux-parisc@vger.kernel.org>; Sat,  5 Dec 2026 03:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60198606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rFWcdzk5
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67be9601f31so1351567d50.3
        for <linux-parisc@vger.kernel.org>; Fri, 04 Dec 2026 19:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442138; x=1797046938; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V8TLdqgCGP7YAMDtmOYRrsVizyenfOrZPJfedKyJbnQ=;
        b=rFWcdzk5pLD4sdAbi7AKJFRxY40uEJ53PGFPl3rScvKHjGolu1gMw7d/EnaTlAyLxe
         7uNlmw5if/G+KgVHq+PdGxfnx/u2+01rY6TDE1ZhmYtG0AlCJcyAzAj+c3UnwLcD50Rl
         gb47asO7QGyvujRio2mWvEOveiUdV2aTyTO/o7aO2sanyHL1H25nLDs4m/ngKWszUuT0
         zeD0PUeQ143ADhnFtf7+uU8dYn78NE/h8fmRAgZI5OXXVAQ6d/PNV0V9pebZM/2wGpRm
         Cgj5puYI0WpNo/MMX/66id2jkSjvivpIqUkBB0Sbls8oS3enzC6xuv6ULXipPgqwtBR7
         +RiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442138; x=1797046938;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V8TLdqgCGP7YAMDtmOYRrsVizyenfOrZPJfedKyJbnQ=;
        b=rMalxLPah9IKW/12ZEELYZc7eWYKeP3LP5I6vpSXPajV8PiTa1iGvv+fA/FvFKfDi6
         9Gg0Q3OmuYdvYScAFL72mN2TK1oWx5byRVZCgeFzs1/NLE+RuAN+1Bv2WrHi0jXt5AFM
         WCOjK2/24Y9JvJhR/lRjIlRdKWwH5Xlgm0BXxmOVOADJ7CPUxgAKnkG/+WN6u6vn5Oh1
         ziDXOZMB6qv/ys/BBLEfP133lwaqgI1HDp20pMADs/YRUBkKrtJVuhQfvtnbHNHEJOKh
         EaxDy+t2Cgol3zm/sx/fu+85RlfBtEvTKYBpkVV4bKUkqPzlRxFQ3xfarFcUqrNgR1V9
         wsug==
X-Gm-Message-State: AB4q+uGs2UNutlqljp3OB3ykyjoShJCjW4kuwBkRYXsDBEeq8vmFLEow
	3DBpkjJ5yjnovnsV7oUrI52eCOBn658Z/LR6gfpUyxYWpJlFVXBZU/Ho
X-Gm-Gg: AZFdTZdrhY0d06yMja1yHRyrr8eli5LJ7KOAm3cy6bzCT/CM6Ez8uKm8hmvE0KNOoee
	/G2GmZWJ/fjbyhlqdWvvYbix8jyTqEsh5cO3GpB/vfvZ9JbkbWt1wCz2+sxLQUyPqLSWG+2Fc2z
	4j+21VL+bSW66a9RaF8SFxzrI57HDWRyugB1Q/b7MJD5P+6c5U4WXbpMTEEWIME90eYyJPJfA9v
	OBQ9fA+RXwthvF+EAV5LtaHN/C9bVFQcsy3O8V5ei4JrOahb1Myfr+gYDLfY+tX5I1MhDBRGnWs
	2Oo1KlrbodYvPCR2VArUm7Q0AbxsqIlWOlYk+S/GcAD+WkZamGaYDrh4yHymKRcxcBBFiUQKSmo
	Q5jv9+Pu3CPyQkRFq5Xxw5uLN/xNlp3lby0mZGeUbhoyEVu4ssjf071uDS+Ai5QxCQt8EgmejbS
	Bt9eLKGr3Cod7T9GWCebB/1xOCZNNtnA9Sgq3BFa7FKtcslk8SrGsDNzaX/si7JAhRrOpvM/T6b
	RPt3oeH+KAL2ersGIE67zrsdby0zwKfTYY8NYyymFyDNGJAmJFRIK5YRZx/pHj0f/0ibyYott6V
	kseRu/cYG6fIbb/UP1cNGN4g343uzYSbBnT1rif1dbZLniBLCMaIu74/ByEPw8pAqiGkkxuasno
	5IiDPpfcpynJo2qXxoFJmNWkLLdoMJVcdN9Epboo7Wd52PlrxCyX+hH2qjEg1ME4f0M4NeWGj4g
	lReg1Zclh8z2I+dME/uwKDvL9fYaRCRV9uEAltbjI=
X-Received: by 2002:a05:690e:11c8:b0:67e:bb56:2529 with SMTP id 956f58d0204a3-67f6ec629ddmr1773205d50.37.1796442138264;
        Fri, 04 Dec 2026 19:42:18 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2c6fcsm1952726d50.22.2026.12.04.19.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:42:17 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Fri, 04 Dec 2026 22:42:12 -0500
Subject: [PATCH 1/5] parisc: Let RCU watch interrupts taken from idle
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
Message-Id: <20261204-parisc-lockdep-fixes-v1-1-6b0cdd3ead82@gmail.com>
References: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
In-Reply-To: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, John David Anglin <dave.anglin@bell.net>, 
 stable@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2421; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=NW5eNyodjrBh9LTH+RH5TX93711DWUwB5bORwu+GOTw=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKFO4Tz7jvsVHB5Eb7qV82pU6+SZKQqMpom/tzE2LVvj
 8BW/qvqHR9ZGMS4GGaKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChYxQPkdNj0MgsLi5NLdJNKyhyyMsvSSzJzM8r1ssvSM0rSC/QS8tMK8nIyC8qTgUaoZeXWmL
 q6uhmZGhgYuloYeZk4Whq4uzsZOjk5ujo7OpkZGluYuBs6WjiamnOwMUpAHPNm0CGv4LHfKW3RS
 m4Zq3W/7Cyot7wk7q+0DWmjbzZ53pK5+8/tYiR4S/vj5WN4afd5unMXRi6jPk0f0LUrfnWcx8F8
 wbYt15w5AIA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Commit 73cb4a2d8d7e ("parisc: Use irq_enter_rcu() to fix warning at
kernel/context_tracking.c:367") switched do_cpu_irq_mask() from
irq_enter() to irq_enter_rcu() to silence a lockdep_assert_irqs_disabled()
in ct_irq_enter(). The irq_*_rcu() variants assume that the caller has
already told RCU about the interrupt, which nothing on parisc does. An
interrupt taken from the idle loop, where RCU is not watching, then runs
its handlers with RCU still not watching:

  RCU not watching for tracepoint
  WARNING: include/trace/events/lock.h:68 at lock_release+0x428/0x708, CPU#3: swapper/3/0
  ...
  Backtrace:
   ktime_get_update_offsets_now+0xf4/0x408
   hrtimer_run_queues+0xd0/0x2e4
   update_process_times+0xb0/0x2ac
   tick_periodic+0xac/0x284
   tick_handle_periodic+0x80/0x150
   timer_interrupt+0xc0/0xd8
   __handle_irq_event_percpu+0x10c/0x95c
   handle_irq_event_percpu+0x34/0xc8
   handle_percpu_irq+0x10c/0x154
   generic_handle_irq+0x64/0xb0
   call_on_stack+0x18/0x24
   execute_on_irq_stack+0xd4/0x100
   do_cpu_irq_mask+0x408/0x5c8
   intr_return+0x0/0xc
  hardirqs last  enabled at (112229): do_idle+0x158/0x584

That assertion fired only because lockdep did not know that interrupts
are disabled on entry to do_cpu_irq_mask(). Commit a739c9192173
("parisc: irq: Trace hardirq state in do_cpu_irq_mask()") fixed that by
calling trace_hardirqs_off() first, so go back to irq_enter() and
irq_exit().

Fixes: 73cb4a2d8d7e ("parisc: Use irq_enter_rcu() to fix warning at kernel/context_tracking.c:367")
Cc: stable@vger.kernel.org # v6.9+
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/parisc/kernel/irq.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/parisc/kernel/irq.c b/arch/parisc/kernel/irq.c
index d9f6cb04e4bc..3b4562e67db1 100644
--- a/arch/parisc/kernel/irq.c
+++ b/arch/parisc/kernel/irq.c
@@ -498,7 +498,7 @@ asmlinkage void do_cpu_irq_mask(struct pt_regs *regs)
 
 	old_regs = set_irq_regs(regs);
 	trace_hardirqs_off();
-	irq_enter_rcu();
+	irq_enter();
 
 	eirr_val = mfctl(23) & cpu_eiem & per_cpu(local_ack_eiem, cpu);
 	if (!eirr_val)
@@ -533,7 +533,7 @@ asmlinkage void do_cpu_irq_mask(struct pt_regs *regs)
 #endif /* CONFIG_IRQSTACKS */
 
  out:
-	irq_exit_rcu();
+	irq_exit();
 	set_irq_regs(old_regs);
 	if (!irqs_disabled_flags(regs->gr[0]))
 		trace_hardirqs_on();

-- 
2.56.1

