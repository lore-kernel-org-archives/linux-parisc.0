Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442148;
	b=0hYYW4RQKHgCnnmB2fEwmE0gWaclBD7Q26VUVabVcj4t47dn3/ZAVqZFuIDgxxjiG/pd
	 H8YE12nmX8dUwvRE4jzSw1UY+rD8EWPQyhslu9Z9vJwhVdSrE9SDcNlCEkGgU55ZReGVS
	 u4VLn5LKAWWkAuKYnb+h9MZywXWmGOjnLd3HT2e8G9kE9vHF6BQL5X8P9vjRCQ+ECq/RT
	 G+FZe01uLotawQjW8DieUmcJ+Dl1nPQmpk22KAz/JoMwV3cgwr52vtF/58rtt5tFuf0Jo
	 sJKBJkoPdvtLNNOYnqxfnjFkafEJNvnq9U8aSbVvH4j6lXOALOKcVWRjXGbocPlq9gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=/lmzOmWjWAZ0PvRTEBIU4gy/0JnSrxROhU4BdiZmTCo=;
	b=4IGdLqulMoffXULZTUuUuDLoFZNUgXDW2WTYUeRS9u2e+hib0Y5ZwqQH9IJqYzHDlEu8
	 YhNSXTtow/CDr8t9znfPUTbgR1bLW7JAGVbvM/tO4AeSCBOHU9672SmVJP4iOwj+yUH1J
	 OGsq+rPAAD87OaLvt+2ObCQquAVWKp5VO4DPY7zesSiJygKqnAPebtX25ZYq/gx1DTO2f
	 9A0Mixs5vXLs6Wyok8Qbg0++FsFsJYvC4cwoypPnGtYrX0dKmuWX/w8wArkfWDT16F8oK
	 uXLtHT9Rq1EHOe1jCkiWPJY5hmMV7CHp8ikbLjIkZEaE7TF4C9a8eHqNsYHelDljm+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmqB6Mru;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2034C606A32D
	for <linux-parisc@vger.kernel.org>; Sat,  5 Dec 2026 03:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2034C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YmqB6Mru
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b4fb5d96b3so23992517b3.1
        for <linux-parisc@vger.kernel.org>; Fri, 04 Dec 2026 19:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442147; x=1797046947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/lmzOmWjWAZ0PvRTEBIU4gy/0JnSrxROhU4BdiZmTCo=;
        b=YmqB6MruqsxE0ST+P1cTl/TK4gMDPJFBzFxdUMXM/WjF59QDNzVoA7fgew75bUoqkA
         exsNGXO+dqXo5yLuSwYUHdBA6619p9Xi91P+0DMhH07/3dfm8Zp2jQqEnPcG2/8ByE4z
         sVY5AZD8v0f7a3VImZNljLOxoWo8pvXfZ4NlwyT4FeUp4yrqSu/CEf/wiGLaC6xlOx1+
         j5vY2j7Dbwr6xwe//9it4uf8rgv6WoVDn4yj6h+uBZf3gtcXH3HyadH4vwMj0MhsmC4V
         /VhDlJ9Yy+krQOJBozNkbzNYa5iKsnL/myq2RJwhTuNpJbOTmkxql+nbviUsmV62nrbt
         YGBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442147; x=1797046947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/lmzOmWjWAZ0PvRTEBIU4gy/0JnSrxROhU4BdiZmTCo=;
        b=gSUG5JKgAqcJoE3uGiyLuWjPibHK9EOgooU4u+EFRfWfnhjlVkroQYj+rAs/l2Q45e
         5X4xM2D//eGnP/B029aBU/M3g5NTkPLmi8j6L5x4qXTei7UajyIw6zPZudLD0dWBftPR
         xa9YZul+OAIPkOj+HBVL+0bNMeN3bxbQxBfohm8+TohNoeW108NzKZf/1D3SoY1R+IKZ
         MOiaJGIVi2Qms0SJf7eOhJEYmSGWhT7xdiOi/Zo4B+AbSOkS1HpEUueMXfDcuA1JxpEc
         W2V5g2GCa42V1Gscn78aTPsk/uaNOfa4bGW5XRldeFGNgPD88KG15n3/c3TLvqFfrRiO
         RDDQ==
X-Gm-Message-State: AB4q+uHmSuI4P1RUZe6hDIEPcjTF5khlOIERjF/uD/4hW8KU9nnq5Y/J
	HJL4oK4ORqDDj9ICJLChrD/1FUvmn3Kia7drQcMQjHJqtZKltVUbB+SI
X-Gm-Gg: AZFdTZfDhU4Sa1opod3hxEm9Jb77wO4Lr4ABaf7Brm2sCuQ9fAQtxYq+yFBbUgLKcy6
	rW0GM4IJpI/z4wOoqC8iEsJ78h6k9RSqkfNCedoYLumHZHt5Q0cNp5qwD+dn5HIR3E0J4V/NTkI
	GlQtyGdjR0jaunApJNrkY0eUpsxYYPqzWQ/2XnuWydgUw1R6+LyXDVkwmGiOCgLrjqjBT8P9h48
	IX7ogqur46SHIdc9xyHI3pIGyli9RoKAlT3Pp1cL+yOkNCiwOyY7tXFJ4rHONBRvDHCeg13s5Nl
	0EWdEeLLI+Dkh0EM6LaAq3rVIEkUQeHdP5TTDwelb9vkfSWmn82uXZbLO2liYM6CRfSIwDXBkIs
	rdPRzMg/+TMP7LeibDi8yuZWWPIVaZ8SwmrtHeuCf566dQzNMg942r4pmKD2ft+zgEAysXbYRDE
	Qum37AHTSSWUNTjnrWnk2/n/zYLUowrm6RdgPlx1qLwhRFqmmRCFqOcx4FVuJwyPi6Y4HPDr/50
	OArlj0JUXKCwzNIvQjbmkIk4uUPUoWfbQRQuVzLdr06bRb6ZQy6f/0PzFI0IJp2wjtEjCB3oGlT
	hD30FkfTHRe/2oW6Ulw5PHjtjV4NoLhef0CR3Vshdu5pHFh2tN85IUV6MsnIQjP/nAkLQ53suCB
	5M0JCQ+tISot4tRmC/bmXKvH3sjGsudLqn2OqVLxPCzLq+CARs02c6GuZlgpXLx603cUhxJ9Gdw
	7v51l4s3BF4gZpNej2UDCoUkTxuXyZP9oWWX8T/XaS
X-Received: by 2002:a05:690c:660b:b0:8b4:deb1:4b0b with SMTP id 00721157ae682-8b5f635077dmr35019207b3.30.1796442147246;
        Fri, 04 Dec 2026 19:42:27 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6604050d7sm18059607b3.5.2026.12.04.19.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:42:25 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Fri, 04 Dec 2026 22:42:15 -0500
Subject: [PATCH 4/5] parisc: Don't enable interrupts in ipi_interrupt()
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
Message-Id: <20261204-parisc-lockdep-fixes-v1-4-6b0cdd3ead82@gmail.com>
References: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
In-Reply-To: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, John David Anglin <dave.anglin@bell.net>, 
 stable@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1683; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=0cTdmD+CYElRnAlpy0KcH72ObEzsuZdK7ptX2JEcvw8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKFO4Rd/5m6dqwMPF/bkLY35Wp7Vv+BqU18sfu3iwRO3
 uSltmRGx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFzj0Mjwz84sOoOX8e
 nmx45bZXPqFkt8mP71SmV28YQVBmemLQkQzmBkOBTTqHap7PfTW29WrOk70LLvm6Uj30TZ3hO96
 9ednO0TxwAA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

ipi_interrupt() briefly enables interrupts between IPI operations to
"let in any pending interrupts". That dates from commit 7085689ed135
("[PARISC] Allow nested interrupts"), before commit e58aa3d2d0cc
("genirq: Run irq handlers with interrupts disabled") made every
handler run with interrupts disabled.

Enabling interrupts in hardirq context lets other interrupts nest on
the IRQ stack, and lockdep rejects it:

  DEBUG_LOCKS_WARN_ON(lockdep_hardirq_context())
  WARNING: kernel/locking/lockdep.c:4448 at lockdep_hardirqs_on_prepare+0x378/0x490, CPU#0: systemd-sysctl/993
  ...
  Backtrace:
   trace_hardirqs_on+0x108/0x2dc
   ipi_interrupt+0x268/0x448
   __handle_irq_event_percpu+0x10c/0x95c
   handle_irq_event_percpu+0x34/0xc8
   handle_percpu_irq+0x10c/0x154
   generic_handle_irq+0x64/0xb0
   execute_on_irq_stack+0x88/0x100
   do_cpu_irq_mask+0x408/0x5c8
   intr_return+0x0/0xc

Handle all pending IPIs with interrupts disabled.

Fixes: 7085689ed135 ("[PARISC] Allow nested interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 arch/parisc/kernel/smp.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/arch/parisc/kernel/smp.c b/arch/parisc/kernel/smp.c
index 36be17e32948..a7c67032389b 100644
--- a/arch/parisc/kernel/smp.c
+++ b/arch/parisc/kernel/smp.c
@@ -181,12 +181,6 @@ ipi_interrupt(int irq, void *dev_id)
 					this_cpu, which);
 				return IRQ_NONE;
 			} /* Switch */
-
-			/* before doing more, let in any pending interrupts */
-			if (ops) {
-				local_irq_enable();
-				local_irq_disable();
-			}
 		} /* while (ops) */
 	}
 	return IRQ_HANDLED;

-- 
2.56.1

