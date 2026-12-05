Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442145;
	b=liG9uESn+plzMeuXhIZtOA/RaRuU/IoAMRrHBmTovhgNvByhRMn3+f3/0SwGnxDavFXv
	 U1HC+FB7gC8JIlcHX1MIFL7aHTZ91yby6FtA+w4gSIR11yne7mP8aeEMlYqMxacUNFo/K
	 +Ubdd6dK41K+oMYmNdOMDNugJJarT1uosrDIobYb7D4D6mIQ0NkUT+aJzBUj0n6JE2o4n
	 Po7FAoL1kMBLyp6uKyhvjxDzXjdmz2PdQNhwL9gJH/gkFG9WxAZJCruqQEce+A7ZWzFBp
	 PcBFDjUGwgsRBGM2pZTaeBueQ8xE3bwlFVLvdDCcOKpTgwOjRNRz6eCCw7koHM7BJ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Ltm3lO9UKJbOLXI36x9k965qTYaUxctFP9xoVuOeIFk=;
	b=VNexBvHeaL3mmvfNMK1HtLp8sM9LaWZN8B41p7dLfnswZarXVF0rewA9c/Rr1pEH+91g
	 HXTfq0VMGhy7PYDVnMwZj/TNeU2lz/ehF60dbXeymJva8cJWVRiIond88ZpxkOGEiiVb8
	 a56XBy5UGxalE6JgvDSUYrQCnJ4vwGYymDVzhwXAVMJEvnw6c7C5GAWEht/9lIkgXRAn8
	 /IdYrEXmNEEsX0wr4zWo/Ug3f5UTajccvKnMmLOKZl6QDjBbuZJmz4LDvLZae3DcMMYHK
	 JJbDsWPdYvbWx71EKZOoiePetUwQEwgJV09SyNQceUE8WZ1ac9KuPS+PcE7hP3JRdfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUJmucln;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83C3606A32D
	for <linux-parisc@vger.kernel.org>; Sat,  5 Dec 2026 03:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D83C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUJmucln
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4c2da74c0so8838657b3.1
        for <linux-parisc@vger.kernel.org>; Fri, 04 Dec 2026 19:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442144; x=1797046944; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ltm3lO9UKJbOLXI36x9k965qTYaUxctFP9xoVuOeIFk=;
        b=RUJmuclnbMGV4zb7ZkOYEE8oBpjWeVeCcGNYEDZsUo3kGoBzTj/DhD2Ow6zIFQakwp
         XfRhXljMNdUoeTNWIT8waPlkAEnVux90lC5v9EhAGq4QivBqvcHulAHIS4V5uSKOWeFq
         DiT0PKxeF7VPXVmnpU0txLvrRVpYc3ak7EqNp0MjdplUMILLsOXq993mwwKuVC1JlHAU
         jtWkSPXfawnZ6i8G1KuiQ213ivE19qlkJigE6ULtzMCVc/B8iQj4H7IP53cLmBQ7ahHA
         tRBm2awBstJzkBcs3laB3n9wODvZ+An96BzWUEu8nZ+j5KziyXaKsIzTH4ByE973z2HF
         wOUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442144; x=1797046944;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ltm3lO9UKJbOLXI36x9k965qTYaUxctFP9xoVuOeIFk=;
        b=MFJWp8Z8Sb13EPUJ2U05X2GDvFdVTJgqhnffISVlYcGZiUzMd1DyCUvYee+/2OX0Rf
         n/3Zlk+ZVvGg21rtHs8eQyZ0qTYg+rI6XflDxjqaPfsBxkfrQdsp8uBAWCg0YXkRSal3
         rx/sVLJYwICqXm1ILhDdvFyuRZk+l5Qr2nN4V2MI+nKMs996WFLAeMFUI6KdvrPEbRcE
         sOq7LPCT7hGxKVXV7+h7dVM4l8Eja5L/MCtO5S0jO0KE73Tf1KSaJV05AgEmrpnX9RXy
         zDsFgk/R2V2pUwISEn33rhfHi7C4qYZTOv5Dey9slboGq0R1K4W013/tKR+4xrIqs+V3
         xskg==
X-Gm-Message-State: AB4q+uFwqFNf6FRRsU+wTOcTuq0leJbz3S5CnoFo8h9YJ0ujq/8IrK39
	tJv9gfZYpUp4f8JrHhSTeRAVTKufT/YbIp2UgC7ozzNjYlZS9yn3Z5dG
X-Gm-Gg: AZFdTZfUhcT12/7QMANsrp1W6sg8hUOOsxIXdXq+uywLvqy4I2WHyip8f14jl8myY18
	D1OyEG1dGRxxE5mBOv3ReMskzujSeTpduL5bBtWSmwi7DRtWDNStcv9jUt0MOY4k3L1HcmzobRY
	uX4uSu5Fuj9PcZm/vlhW/uCRhX3IPOcuyWgvRhthLcaOR7yyeM8pAjDqEtyNxb1UsYQoOyMYGK8
	wtCx+9t4mUYilqrYQ/h6tN86tZ9qoFUxSdkiYufVioRQ31rhGH11UbzZPR5ZJwgLFL/zBL/zDsj
	AIaXg5EcTIxuS9JswmuzimuSK4x9ZeabPb6rww35S/Dzt8DJjHGnxaFR9Mqx88XkQfU39tExewN
	Wea+L8yhHc4Z2wJ03uJ7RrZjhcbSvC5LwCdE0yXi6OKQ8eXyYJsR7gm91JaQpohMQYXnlhM6WI3
	8dUu/iqBey73QdhUIkeRG186HmnhYLTowOVQ80dsCoGfY9NOQ+NpWOlL0QtHfZOAXWe1C/b89cF
	fKYUjx9+r/Z+kVTcmIBnmZPZyuWbspJTra6X1rrJq/RtmGHXKQcjflmfTOAFLfhJzUM1fdIQ1FG
	SJeyqZcpsPVbY85A81c8dYbQFPzz+zJFFq+z5JMQeQ7cC+yvOUhfGW4zs7yNJNP3PpiZeA7acMn
	tnvexKElgJk2idvdjKOJVLyuyLeEJDpaNi8XvNn35Rd3Zcf70EVI5tcijeNSkpQ1CbyZDjj7sGL
	qvr9vnwFdmcf9Qqymg/g==
X-Received: by 2002:a05:690c:968a:b0:8b4:e794:87ff with SMTP id 00721157ae682-8b660627e9dmr18168897b3.23.1796442143851;
        Fri, 04 Dec 2026 19:42:23 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6f9873297sm59017b3.41.2026.12.04.19.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:42:22 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Fri, 04 Dec 2026 22:42:14 -0500
Subject: [PATCH 3/5] parisc: Use inc_irq_stat() for the FP assist and
 unaligned counters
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
Message-Id: <20261204-parisc-lockdep-fixes-v1-3-6b0cdd3ead82@gmail.com>
References: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
In-Reply-To: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, John David Anglin <dave.anglin@bell.net>, 
 stable@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2346; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=T/x6rXUhNl9KfL01ffOZPweD6YComeaiBJpPxUzeodA=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKFO4Rdd/8JS6la/4B1gnxIgLXp68n/qzblM4vK9dYLH
 ii9Urii4yMLgxgXw0wxRZa49Yoss9p2LPU5Lf0LZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jOIhcnoMGpnFxaWpRbppBUUOefkliSWZ+XnFevkFqXkF6QV6aZlpJRkZ+UXFqUAj9PJSS0x
 dHd2MDA1MLB0tzJwsHE1NnJ2dDJ3cHB2dXZ2MLM1NDJwtHU1cLc0ZuDgFYK5xesDIMP9b3j7O1z
 ezj7xwP/Wm6fstljvy/bdXb2Je6vGvWSL+sC7DX3HRafcMrS8KaKh6BunafY22nl7x/PlKGZEJX
 0+VcDJYMQIA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

handle_interruption() enables interrupts when the trapping context had
them enabled, so the FP assist trap (code 14) and the unaligned access
handler can run preemptible. Both bump a per-CPU counter with
__inc_irq_stat(), which is only safe with preemption disabled. A task
can migrate in the middle of the read-modify-write and lose an update
to another CPU's count, and with CONFIG_DEBUG_PREEMPT it warns:

  BUG: using __this_cpu_add() in preemptible [00000000] code: systemd-timesyn/1338
  caller is __this_cpu_preempt_check+0x38/0x4c
  ...
  Backtrace:
   show_stack+0x68/0x80
   dump_stack_lvl+0x1a8/0x260
   dump_stack+0x34/0x48
   check_preemption_disabled+0x18c/0x194
   __this_cpu_preempt_check+0x38/0x4c
   handle_interruption+0x674/0x106c

(The rest of the trace is garbage from the unwinder bug fixed by
"parisc: unwind: Stop at interruptions from user space".)

Use inc_irq_stat() instead.

Fixes: d0c3be806a3f ("parisc: show number of FPE and unaligned access handler calls in /proc/interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/parisc/kernel/traps.c     | 2 +-
 arch/parisc/kernel/unaligned.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/parisc/kernel/traps.c b/arch/parisc/kernel/traps.c
index 4c7c5df80bd0..b3528696e572 100644
--- a/arch/parisc/kernel/traps.c
+++ b/arch/parisc/kernel/traps.c
@@ -633,7 +633,7 @@ void notrace handle_interruption(int code, struct pt_regs *regs)
 	case 14:
 		/* Assist Exception Trap, i.e. floating point exception. */
 		die_if_kernel("Floating point exception", regs, 0); /* quiet */
-		__inc_irq_stat(irq_fpassist_count);
+		inc_irq_stat(irq_fpassist_count);
 		perf_sw_event(PERF_COUNT_SW_EMULATION_FAULTS, 1, regs, 0);
 		handle_fpe(regs);
 		return;
diff --git a/arch/parisc/kernel/unaligned.c b/arch/parisc/kernel/unaligned.c
index fb64d9ce0b17..454daf1f22d4 100644
--- a/arch/parisc/kernel/unaligned.c
+++ b/arch/parisc/kernel/unaligned.c
@@ -378,7 +378,7 @@ void handle_unaligned(struct pt_regs *regs)
 	int modify = 0;
 	int ret = ERR_NOTHANDLED;
 
-	__inc_irq_stat(irq_unaligned_count);
+	inc_irq_stat(irq_unaligned_count);
 	perf_sw_event(PERF_COUNT_SW_ALIGNMENT_FAULTS, 1, regs, regs->ior);
 
 	/* log a message with pacing */

-- 
2.56.1

