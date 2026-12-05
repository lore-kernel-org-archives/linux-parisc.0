Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442151;
	b=iZIOts3UAkMCjSPn1QWZQBDsCcSOcWVoolx6LiDoNR58UzDPwOSboGTIzk10uo8f+DIY
	 hH0OTyd7ui4UNL/upn8IMKZ7ut5JhoqfmfZCLPyZ+DySl/2QqmCCplDNYi6Nf6mB8mfbN
	 FcsYustWJXGeIYL3v5q7yUHsbryJfe+Yc0bWR4iUTE7lOrZB0SqjRik+nf9840/+OTvtQ
	 C+W60SToEKFZs//II09IhVjM1aLMVhrFjX7g8BDg/Wu+zIdJ46y64lYEriW3LyQ0Q9xXH
	 MmZbFHRXe3V5YUZ0y8hq56K95Kh3qZZgjg7itxJKpvMVFiv9lkmKhBcwh+d+/bGF1Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Majshw+4FBK2K91NabZlXWYMV+elZ+Mj1G248awohxQ=;
	b=SoeVBOuGp9NNu1iL5t3VYKL6XiGA2RD44wNkFREI7HPsuoIxNt9djWv5d6RMXVoEkmqI
	 vZK2DNcyAbpTaUsxJRQFcqUgC/knc8rB1VjWYCr21mJ3NmK9b77P87nnDEQ5/QtXE5q1h
	 4bI2N/Hps9xF0T3iO2q9JdJszcZcyqWdri4XeQcqraRFJoUDHet0+Yx44Tc0Lz7IfLGik
	 Iicl5xfDBn7Dkyha2l+8FEXsNEg8nDlLfK/OIshWS/C9wEQ7QJ0anhNkbmBrwpYXOTdT6
	 iGpkXE1tWFQo2sQLblyAYmzU7/7Bv393kyogRuDr4H79IFvWXM5JRMg5U9up8s3DNbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VX450/g0";
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5E7606A32D
	for <linux-parisc@vger.kernel.org>; Sat,  5 Dec 2026 03:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D5E7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VX450/g0
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b5c0d8a835so19205177b3.2
        for <linux-parisc@vger.kernel.org>; Fri, 04 Dec 2026 19:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442150; x=1797046950; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Majshw+4FBK2K91NabZlXWYMV+elZ+Mj1G248awohxQ=;
        b=VX450/g0s8n6rogY0Of8NFbdi1zV093leIzuNB2qwF3x8YZbj7dxT+URSXRD1S2P2i
         DbLcNpIFWnHHSTIC9Ina0C/UHNzv8fs7EnFB7in7PZdNogMbxmFwpiqBW6hUel0F6nJd
         DX8sRVho2iVpo3ZxvX8YlqG4kL4q1Fn+O6i6hmZY21Soz2PslVpxvH/cyHN6MS21mIft
         db4jZn+/z3L8Uf24J1rw+ZkDP8VY0Vl8Pa4PKUTlZSYGgQnEnnKwYqWo6sJgX8/kqTY6
         cMYNROFz/Wb6CSTgn6aqw2jXCeI2m7Oqu8LjEnAxYiXteXDUrHdeY0t4Zy/6pwPgrKgR
         50dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442150; x=1797046950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Majshw+4FBK2K91NabZlXWYMV+elZ+Mj1G248awohxQ=;
        b=zNKQCIwHcl2gil6rxt76C6fVYhX0XBBp8HJowsKz0FXbSmBVjPzjqandyg+SelVsHI
         XWN1NRNWy2+9BO5HuRJ+CkvekStFjhwKd4PhAqmjMf+4w+HXT3oX2WYDjkgXCjkW7fqV
         k45RuO5FlrYbDR2W7nB8uVFvdHoyzTRWcbw9MQY7J8SlSYuIrjJFzwaHNQcZwVTnhx0m
         QAalqRH5u14cwiUACWCTN34fyeagBhosi3cG9+7Ggz5x0IQBtR14MAGQGuvD/Fo9rJB5
         PS0F3rc/HdUM074B3mqZUL5i1McJiydq1VWdKM1Ppd3eZCLtecItdvGfLGqeB7PTex/K
         Dj9A==
X-Gm-Message-State: AB4q+uHn+C2Jlvm/EDfDc/suxIg29lcTEEksBWa+tds/rJJbrBfX8vND
	OSR9wNLMeN1o9ig533Eh3wfk3l6Hn2ByYOBYyTRZb4ujCwy7cifONlWI
X-Gm-Gg: AZFdTZcDu2VIDMYKmsOq/94YufByRVcOMvtksHFaZ8ntO3HJ6Z7O0JT8I0eG0CV+/uC
	yYALylzjvgG6HOwMnRnedqF1SKte2hPo6rvasuJPY65t4LXtQDXXjsW/k8Xv41z+EsBn48nnF7x
	mLtXrIMwVd4fGcdKQJyoitiwxgU4HZvjbo+bmT+oXfqvrC8XBDS5vmABK9qw9TDB4rGi33S1KRx
	vAwta5tPfs733dMM2sPUnXFak8IiqqRYFMOCsMLsJiIoB76SvyBEB63o7aJ+Q2vnUxxDxeW5rqD
	YPNe57ETKvI3uSu4JeTH2MOxA6bp570YM20CVXfOgfz6/IVeZjrGRmo8qsKH1tX9DACS8nl+qyg
	O1igx5iKzIjcODmc1e1uXQ6qwQBwiRGD5PM7lZl3vFhV0AbUxMUngnYNqGu7dvOEf0zy7sdPonL
	LVzPkYsznnaTJohuMuCj0kSi/3zrc8KGV7zoS9LM0WeThkpcfdmajtAvhHp39kyFbf4k1qYnwlY
	V524/jsO7/sW2MmtpaC0lZEWiR9jzIKYsgB/v92vd24kn9Z6JuupLpHwbYUiLESswDhX8lYCkt8
	qQO07FqWhMJZWjuhZGDLo3X+AywcfkcT6vlg1zpiCuiAq5ktnY5Szxsf3dCbZ5bcz6iQET+VKxz
	1ATZFNhv7W1pHBzi8uAer+xwn6PUAonZjAv3wC5IS4HJhNy7RCWt5dTJan0Epf0YtzOrdBsjnJh
	aY8m7eoiboQO54hxRm7y0kGSDVn9tIu7jdTP3tM/Y=
X-Received: by 2002:a05:690c:3512:b0:8b3:549:b07f with SMTP id 00721157ae682-8b660661318mr25153147b3.18.1796442150020;
        Fri, 04 Dec 2026 19:42:30 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660866904sm18668787b3.15.2026.12.04.19.42.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:42:28 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Fri, 04 Dec 2026 22:42:16 -0500
Subject: [PATCH 5/5] parisc: Don't sleep with pdc_lock held when taking
 down a CPU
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
Message-Id: <20261204-parisc-lockdep-fixes-v1-5-6b0cdd3ead82@gmail.com>
References: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
In-Reply-To: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, John David Anglin <dave.anglin@bell.net>, 
 stable@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2495; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=e4uxixiKWZi9El0YdTkDUVjHCqjDTeNjgav3XlK27wM=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKFO0Qas+dtPRs352btnFt6nzTXKZlnHv8UvXfz1Gf/1
 m+Ie3y8uuMjC4MYF8NMMUWWuPWKLLPadiz1OS39C2YOKxPIEGmRBgYgYGHgy03MKzXSMdIz1TbU
 MwQydIziIXJ6DBqZxcWlqUW6aQVFDnn5JYklmfl5xXr5Bal5BekFemmZaSUZGflFxalAI/TyUkt
 MXR3djAwNTCwdLcycLBxNTZydnQyd3BwdnV2djCzNTQycLR1NXC3NGbg4BWCucdZjZJj/3Ujs5f
 YZfJcSqmx85kr1eP1ffY4tPfNNL4/3PlGlN5MZ/vC0Zcw03bbQ884rjexj1zzicnSusdw/L/yuS
 eevxq+tbfwA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The firmware may need up to 8 seconds to move a CPU into the
rendezvous state, and no other PDC calls may be made meanwhile. So
__cpu_die() takes pdc_lock and arch_cpuhp_cleanup_dead_cpu() releases
it after waiting with schedule_timeout(). pdc_lock is a spinlock, so
this sleeps in atomic context, and when the task migrates while asleep
the lock is released on a different CPU than the one whose preempt
count it raised:

  BUG: scheduling while atomic: cr16-hp.sh/1660/0x00000002
  ...
  Preemption disabled at:
  pdc_cpu_rendezvous_lock+0x38/0x4c
  ...
  Backtrace:
   ...
   schedule_timeout+0xd8/0x240
   arch_cpuhp_cleanup_dead_cpu+0xc0/0xf4
   takedown_cpu+0x2a4/0x3f0
   cpuhp_invoke_callback+0x208/0x3d8
   __cpuhp_invoke_callback_range+0xbc/0x19c
   _cpu_down.constprop.0+0x368/0x5dc
   cpu_device_down+0x90/0xe8
   cpu_subsys_offline+0x30/0x44
   device_offline+0x1a8/0x334
   online_store+0xb4/0x274
   ...

  DEBUG_LOCKS_WARN_ON(pc - uval > pc)
  WARNING: kernel/sched/core.c:6092 at preempt_count_sub+0xd0/0x15c, CPU#0: cr16-hp.sh/1660
  ...
  Backtrace:
   _raw_spin_unlock+0x94/0xec
   pdc_cpu_rendezvous_unlock+0x38/0x4c
   arch_cpuhp_cleanup_dead_cpu+0xe0/0xf4
   takedown_cpu+0x2a4/0x3f0
   ...

The second warning turns lockdep off. On a C8000 that ran CPU hotplug
in a loop, the machine later hung in smp_call_function_many_cond().

Busy-wait with mdelay() instead. It keeps one CPU busy for the 8
seconds (2 on 32-bit) given to the firmware, but any other CPU
wanting PDC already has to spin on pdc_lock for that long.

Fixes: 88b3aac6228b ("parisc: Implement __cpu_die() and __cpu_disable() for CPU hotplugging")
Cc: stable@vger.kernel.org # v5.18+
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/parisc/kernel/smp.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/arch/parisc/kernel/smp.c b/arch/parisc/kernel/smp.c
index a7c67032389b..2fbe4b96e96a 100644
--- a/arch/parisc/kernel/smp.c
+++ b/arch/parisc/kernel/smp.c
@@ -493,9 +493,8 @@ void arch_cpuhp_cleanup_dead_cpu(unsigned int cpu)
 {
 	pr_info("CPU%u: is shutting down\n", cpu);
 
-	/* set task's state to interruptible sleep */
-	set_current_state(TASK_INTERRUPTIBLE);
-	schedule_timeout((IS_ENABLED(CONFIG_64BIT) ? 8:2) * HZ);
+	/* pdc_lock is held, so wait for the rendezvous without sleeping */
+	mdelay((IS_ENABLED(CONFIG_64BIT) ? 8 : 2) * MSEC_PER_SEC);
 
 	pdc_cpu_rendezvous_unlock();
 }

-- 
2.56.1

