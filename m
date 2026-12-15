Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375893;
	b=zW/X52lbNYC1I3Q0jDl3Og5Z3Dk+IbEJjZ/3AEj2wxTXiPEuyExEPzFfy5BfrNanlLjM
	 tI8HHcmqNtNs2Mrp5f5x19pe2qjcX8/9HyFdH7uZ31sCoQ/UDY88CGCob3kL/l/lOZf3O
	 LeU4/cSyV1q1XviVCXNkCzj3r9Pr6GD3PBK0lrdC+MrcCKTudmdrKgWBA0euMBHJfBmnd
	 Xe8T8CyEhGR8NynL0ByKjMQrrFT6iJ6NXwyKPrJn9By2BENuv4nW3H3avfhk4ocgL7nmr
	 rhzbilJHghXXS1ikJoA1JzFKmYrgGk6ku+ALNQC0QRXuLLfKOowszc7zk8SVrJm2gNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hujAykAxlT/4CRhURt1Sg0xYMUAer8UtL3vAJJA7b7E=;
	b=T6COyCUqB6w8rwBedHgsiN7Y/hs1gB5/VosGQVB2PCuruz8LSvFlzAvcYfqrLBeapcFD
	 NUYqSbP+l+RmdHbu0s3ahHrTQM8gepBy4vcr8ZbKa4KuC1Beh+k/ldi5EybyVHAa3GHu6
	 HmUS1G/Y1OyUFnQLzWBFjJOSqWDCy1tK0cPH0celC2vBUhj0szoPoauASGHbbYzaa2O89
	 rvPng+I93lafgQyPoek4/GVRnxsP15EC/7ACsrS9EYDJ3Br3oUU8H+gUR1pzQjOrCcU3a
	 bY6oneC5DuNfZrRIFdHyNRwySibbZ737cCNF5VDYiPYzmM2sjOVKW+1TdTDjeIwsBow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+MEpouR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8977606A327;
	Tue, 15 Dec 2026 23:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j+MEpouR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8BF51F01564;
	Tue, 15 Dec 2026 23:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797375893;
	bh=hujAykAxlT/4CRhURt1Sg0xYMUAer8UtL3vAJJA7b7E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j+MEpouR+pN8YVxpCsUvgiQ6RYlYgdr6JkOQgRTlK6pOdOsmt+0KshzxOrdOWQI71
	 M0i9pF27otvbWMsUrNQiToLebt+b4+5r9m29IKlpcgEv5Q6uRaFaFSnzXTn634OjkQ
	 oBvCUqbJl7M+S4ic3BJD01xQeWpXgKNxtFp1X8hrnRZTSWRiCdZAck5EgrGPAzwVOT
	 3T9o5iZ9dQ+g/CFodsZWz3EDK7hFPtzQmwC/H8AYjPBJpOQ/EGHUu8oEIK2c8VYCIa
	 3WRlAfK4KX8D7DAhHXhwsJ5Enf6hBOY6QkZxojim+hkpfIgjAWNCOOgXRVb170OpdD
	 qKIlevL+UXHTA==
From: Helge Deller <deller@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: deller@gmx.de,
	linux-parisc@vger.kernel.org
Subject: [PATCH 2/6] parisc: Use generic uapi/asm/msgbuf.h header file
Date: Wed, 16 Dec 2026 00:04:42 +0100
Message-ID: <20261215230446.22864-3-deller@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215230446.22864-1-deller@kernel.org>
References: <20261215230446.22864-1-deller@kernel.org>
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Helge Deller <deller@gmx.de>

Switch to the generic header which now supports big-endian targets too.

Signed-off-by: Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org
---
 arch/parisc/include/uapi/asm/msgbuf.h | 40 ---------------------------
 1 file changed, 40 deletions(-)
 delete mode 100644 arch/parisc/include/uapi/asm/msgbuf.h

diff --git a/arch/parisc/include/uapi/asm/msgbuf.h b/arch/parisc/include/uapi/asm/msgbuf.h
deleted file mode 100644
index 3b4de5b668c3..000000000000
--- a/arch/parisc/include/uapi/asm/msgbuf.h
+++ /dev/null
@@ -1,40 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 WITH Linux-syscall-note */
-#ifndef _PARISC_MSGBUF_H
-#define _PARISC_MSGBUF_H
-
-#include <asm/bitsperlong.h>
-#include <asm/ipcbuf.h>
-
-/* 
- * The msqid64_ds structure for parisc architecture, copied from sparc.
- * Note extra padding because this structure is passed back and forth
- * between kernel and user space.
- *
- * Pad space is left for:
- * - 2 miscellaneous 32-bit values
- */
-
-struct msqid64_ds {
-	struct ipc64_perm msg_perm;
-#if __BITS_PER_LONG == 64
-	long		 msg_stime;	/* last msgsnd time */
-	long		 msg_rtime;	/* last msgrcv time */
-	long		 msg_ctime;	/* last change time */
-#else
-	unsigned long	msg_stime_high;
-	unsigned long	msg_stime;	/* last msgsnd time */
-	unsigned long	msg_rtime_high;
-	unsigned long	msg_rtime;	/* last msgrcv time */
-	unsigned long	msg_ctime_high;
-	unsigned long	msg_ctime;	/* last change time */
-#endif
-	unsigned long	msg_cbytes;	/* current number of bytes on queue */
-	unsigned long	msg_qnum;	/* number of messages in queue */
-	unsigned long	msg_qbytes;	/* max number of bytes on queue */
-	__kernel_pid_t	msg_lspid;	/* pid of last msgsnd */
-	__kernel_pid_t	msg_lrpid;	/* last receive pid */
-	unsigned long	__unused1;
-	unsigned long	__unused2;
-};
-
-#endif /* _PARISC_MSGBUF_H */
-- 
2.54.0

