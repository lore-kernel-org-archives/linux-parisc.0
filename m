Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930934;
	b=iAjh8ldgfvSkq+tzVsgNepmzVxtAqon6tVfrxl8fSPoJjeDK5VtGvr2OoMj6Y24GCGzA
	 sRhBzGPf/L/6/4/oM4okC9NThbI0IeFUlFM0RYi+MukPwiuKa7J4+3Y6tfscQTpE3eBtZ
	 F8CXccSLrw5pWjItYp9wxDtU10pe06JNqsSchz4xTySQh+jVWdk4VE/Rw+MM8rUnqf4JK
	 JiVkP7x3/95WMc2mPEsXSOXthpQkvGWuP71gCfKwnjculgH5xKRhvoXUW2tHt/Zb3PwKK
	 L9896tHIpjZiPiYFTewXBIUUsdx7Kdy1dYrnbxkKWOkPtyJxZHX5/NHar4gk5c6KrrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Cpka63E+3eHZG75eI6oTAIFhWBGSDAi7xIQkWuYuF2U=;
	b=o6ZWvQEqaj/zvS1DYRRifQ5O1wjMukhUknYlxUDJM1bIczL/7Y/Bvkd0oUUCR86KspmB
	 P+6W/ZefOyQwLIH7UHftLCjwSeR02oqCqWsmqML3d2LNW0QW7rPwXrTJaAwtgusRUQq3y
	 R+9jv58bhO39UPBS+6YZX9YypOZPb8aSBPHwYYQ5C+T5+aCUg74pKLYYfkqGk7M2yiiix
	 BUuhHcv9JJaJkhX/yX9GpuG5FJy3tM8lqnamTa4dEABF/A8WfeZ3aJDzQA5rA7QB8xlY4
	 ydMbxAlqQAbyPwNcw3EMNv0wMLtBS0gyyotArhMPPGPSgbSg0C6LBOkORKNKrZZU9Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Klty6oyh;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 584B860A380C
	for <linux-parisc@vger.kernel.org>; Thu, 10 Dec 2026 19:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 584B860A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Klty6oyh
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4cde21f3efcso6114fac.3
        for <linux-parisc@vger.kernel.org>; Thu, 10 Dec 2026 11:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930932; x=1797535732; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cpka63E+3eHZG75eI6oTAIFhWBGSDAi7xIQkWuYuF2U=;
        b=Klty6oyhEoLbo/ynRQLLTm8/ylCB7Y/IVpmS6+XVqeDTbg2JnCasLDiSEmPRfu3N5V
         mvdXTJ9rtTE0P6ohL6xHwE6FCrERbJ4UoEONGUe4Cq5MKj4iq+3c6WBxgLVyAvA5oRRa
         VaZwmH+fcENyM1gH7zXpWOgYlDQDgX2931UMoLcApwiWsZFuRbyDa1l4GWoiJBUfSAgi
         3VHWykcCotnsdx3OEJW6f+QLt8GV5/N3j+M0nsMrA+nNJP6NF3ZhPioowuFivFNuNiXM
         ts3RpwSdYbwpaYW8unZYbC+huJL7+2t4n8vwZUHdD1YyCcYhHUi4K2w09kOTW8o6m6fK
         5Gyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930932; x=1797535732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cpka63E+3eHZG75eI6oTAIFhWBGSDAi7xIQkWuYuF2U=;
        b=VjODIVCuVxsn/sl9ogMx4F12OIIwCuBNb3I57MpSxv2j5NYhXSJX3Au8ucaTpZJQpg
         Nl84ngnHxN8uLe0Be6vADtrWn6gZcSuXOncUh8TNYL3cufJAHf8vWCh/O19OHNWhSKjN
         3dDSd8viDMpEtdCsuusARL4yF04eELxttTlHkWl9UFm0GoTOESHwHtN/K6RKW7ebQCAg
         Rsmfmg7k72FeRcxevbMPhp9R+8D1h2hgV52zvYR7R/++OwTxGliFMOsw72uDHi3kuXBg
         O6AuYKw4Zv+CAeJd3XhDaode9RRXzcwK8ShXPFMRSh8uhU247kwNrtpD0f7YOBv9Mmkl
         RI3g==
X-Forwarded-Encrypted: i=1; AL+hErGuihB+PmlUsMhAyj8nybi39t8nB8cjSuhilo9CAykV8MHC/p1YkC8kbEm/g/74nx6s3vp2K9d/yDUYtCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVHxGvVeah+ly5f9iQZVJzpv3cNs4FSRCoKe6EzF0MG92bcf8N
	lEzJr9TTnwlPhLsGRAEu1+znV4E6mMHwyuJtgyhWCmMPKlzjZXeg8JJP
X-Gm-Gg: AZFdTZcNk5cqmxePuG8s12vG33pLyksmdJR5kS5q58US6bm5lvS392W+JFVdIOGYWGG
	Q32N7/z76kaBbe0mGcuhXUBjxuBhGdmSgxVt5LPSPywROLK5AkxHCH4jDI9Ym9ZfizqGLx/cBH7
	A09Wo2u2J7MF7n1CSrY9u5KrHTSfteYP3pBPKdW6EQIYKkGvUu7HM0646dSFU3Ah1wFhjrVVYve
	E2hOLBhvTKC+TTjVgC3AcngnxtQBzGJz7Em07VFXlOS11rtDUe24D/QE0bCzfQ6MIQSq+we67EP
	E5iW8Di5Tao1jCX73Q9pmyU6cP70ZARhqKnLUUYhIrJ41onaC+ONVy2QdQaT3H7jZkulCvRJNxT
	NZg1GY+ic+g9GcuSjLvrWzBY3MemNeTtNTGJWRjxvTOhwy0dhf+D290AmMgn0c82Wk2uDTjve2N
	ZcbJsq7ejXi7mWIkew4y8yTFjMs439dxWnX3ehZPN6ZkBN/s1m0CrOx7uwici0+Mc+GDsvfBgBZ
	pG+/RaPIFq+44srhbO42OcAIRD+C8v6/FJKyMkSDL5XL8Zju//yv7Pb79q6gmX2oLZ07A7KLFtJ
	eVstcwoxRx0fzwViyaZAaZUZaSEUJI3VjpN0h/MvBrYHMFnKhkbJALQmiQj5HDFHPpB+NtOOFZD
	4fK9cmB+d397J9FLVpDHtiA46jYlixby5dsbfaGjVCeuEiMcInIY4QUF4VNccjJP39ILP8n23ij
	ddjQhs0tlh+pviwMjCwYlBre02sB7UpvTfttYqd97dDIqf0nr7VPLC584IoY4lzkXXar6lrok4/
	e9H
X-Received: by 2002:a05:6870:b020:b0:4bb:350c:c1d2 with SMTP id 586e51a60fabf-4fac3481f97mr104679fac.29.1796930932266;
        Thu, 10 Dec 2026 11:28:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:36 -0700
Subject: [PATCH v2 6/8] tty: forward io_uring commands to drivers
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
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-6-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

TTY file descriptors share the TTY core file operations. Add an optional
tty_operations callback for io_uring commands and dispatch it on TTY
and console file descriptors, as for ioctls.

Reject new commands after hangup, but forward cancellation of outstanding
commands to the driver that accepted them.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/tty_io.c       | 35 +++++++++++++++++++++++++++++++++++
 include/linux/tty_driver.h | 15 +++++++++++++++
 2 files changed, 50 insertions(+)

diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index ce4702a44d75..cdd7e7134bbc 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -90,6 +90,9 @@
 #include <linux/ppp-ioctl.h>
 #include <linux/proc_fs.h>
 #include <linux/init.h>
+#ifdef CONFIG_IO_URING
+#include <linux/io_uring/cmd.h>
+#endif
 #include <linux/module.h>
 #include <linux/device.h>
 #include <linux/wait.h>
@@ -456,6 +459,29 @@ static void tty_show_fdinfo(struct seq_file *m, struct file *file)
 		tty->ops->show_fdinfo(tty, m);
 }
 
+#ifdef CONFIG_IO_URING
+static int tty_uring_cmd(struct io_uring_cmd *cmd, unsigned int issue_flags)
+{
+	struct file *file = cmd->file;
+	struct tty_struct *tty = file_tty(file);
+
+	if (tty_paranoia_check(tty, file_inode(file), "tty_uring_cmd"))
+		return -EINVAL;
+	if (!tty->ops->uring_cmd)
+		return -EOPNOTSUPP;
+
+	return tty->ops->uring_cmd(tty, cmd, issue_flags);
+}
+
+static int hung_up_tty_uring_cmd(struct io_uring_cmd *cmd,
+				 unsigned int issue_flags)
+{
+	if (issue_flags & IO_URING_F_CANCEL)
+		return tty_uring_cmd(cmd, issue_flags);
+	return -EIO;
+}
+#endif
+
 static const struct file_operations tty_fops = {
 	.read_iter	= tty_read,
 	.write_iter	= tty_write,
@@ -464,6 +490,9 @@ static const struct file_operations tty_fops = {
 	.poll		= tty_poll,
 	.unlocked_ioctl	= tty_ioctl,
 	.compat_ioctl	= tty_compat_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= tty_uring_cmd,
+#endif
 	.open		= tty_open,
 	.release	= tty_release,
 	.fasync		= tty_fasync,
@@ -478,6 +507,9 @@ static const struct file_operations console_fops = {
 	.poll		= tty_poll,
 	.unlocked_ioctl	= tty_ioctl,
 	.compat_ioctl	= tty_compat_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= tty_uring_cmd,
+#endif
 	.open		= tty_open,
 	.release	= tty_release,
 	.fasync		= tty_fasync,
@@ -489,6 +521,9 @@ static const struct file_operations hung_up_tty_fops = {
 	.poll		= hung_up_tty_poll,
 	.unlocked_ioctl	= hung_up_tty_ioctl,
 	.compat_ioctl	= hung_up_tty_compat_ioctl,
+#ifdef CONFIG_IO_URING
+	.uring_cmd	= hung_up_tty_uring_cmd,
+#endif
 	.release	= tty_release,
 	.fasync		= hung_up_tty_fasync,
 };
diff --git a/include/linux/tty_driver.h b/include/linux/tty_driver.h
index 26fd80dc39e2..fdd5334f507f 100644
--- a/include/linux/tty_driver.h
+++ b/include/linux/tty_driver.h
@@ -238,6 +238,17 @@ enum tty_driver_subtype {
  *
  *	Optional.
  *
+ * @uring_cmd: ``int ()(struct tty_struct *tty, struct io_uring_cmd *cmd,
+ *			 unsigned int issue_flags)``
+ *
+ *	Handle an :c:macro:`IORING_OP_URING_CMD` submitted on a TTY file.
+ *	When %IO_URING_F_NONBLOCK is set, the callback must not sleep. Return
+ *	%-EAGAIN to have io_uring reissue the command from a blocking context.
+ *	A driver that marks a command cancelable must also accept
+ *	%IO_URING_F_CANCEL after hangup, when the port may no longer be live.
+ *
+ *	Optional: called only if provided, otherwise %-EOPNOTSUPP is returned.
+ *
  * @set_termios: ``void ()(struct tty_struct *tty, const struct ktermios *old)``
  *
  *	This routine allows the @tty driver to be notified when device's
@@ -468,6 +479,10 @@ struct tty_operations {
 		    unsigned int cmd, unsigned long arg);
 	long (*compat_ioctl)(struct tty_struct *tty,
 			     unsigned int cmd, unsigned long arg);
+#ifdef CONFIG_IO_URING
+	int (*uring_cmd)(struct tty_struct *tty, struct io_uring_cmd *cmd,
+			 unsigned int issue_flags);
+#endif
 	void (*set_termios)(struct tty_struct *tty, const struct ktermios *old);
 	void (*throttle)(struct tty_struct * tty);
 	void (*unthrottle)(struct tty_struct * tty);

-- 
2.53.0

