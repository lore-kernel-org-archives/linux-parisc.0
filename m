Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442137;
	b=sK2Ck1cScSEVyXm92vsRrnZaa45wpKLWXW+yVEP5vY3rNy+PmXDKxvq+vFjwC7/mfs9U
	 0zuZvwqwCqDyj32YN+nEPfgz9htiEnjKFFIYuKb36ufuSpNbdvkOUpQRQ9N2ao0NSWCNJ
	 pcLEnZC5CbfONDFOTfmYCTzX1IClVjbAN7tUNL5NRaRC2wBU3H0+sUl3DbSADUsr0apjT
	 bSfXvF0hBemwx3+gDKSXnFFbOvys5W2VHU/X95yOMy3hGbmASnX0x4AiZdklCFGBsvO5n
	 Pm1Fz6UpMgejUVCCu5gLEUH2kMdJoneXVEUah6XYT5AHPhIlWMWw8PwVz616nzxAc1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=tVZ0Qgo0hkX+ka7h+msT9SdnF0YCZ2N6czq3Lvnylfs=;
	b=HChjeSBYBhR1Q8GjyzBG4MFNnf6w5iUJrdauoLWeLbECsP3snnpBD7nGkhjfyS9KQFzu
	 5qrqcAuRTk/ltlrMYvkDAIL7piJvOkTQ4KNJwoZmoaU/EAAuNd/E4nZ0GxuMrCNsQzbY3
	 JrLfkHk5pzA38oeyfII7OijB90zl8udZVKfrfEXz8jhwQpwOzg0cAhWbhdPz87TnwToc+
	 Ql2ZxG5YR3N0H1LtrVXVQqRgP6jl11SOY5xpuhbGi0W+7UY5ueh9vY1NmiCwh4mhG7/Y4
	 RZQgocV+1cBTBeyOU+uBYMUcskmda55cOu6Y6IZscxFJV2Da0XP9lpElTKIof3Ws5Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7pzNzmM;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FADB606A32D
	for <linux-parisc@vger.kernel.org>; Sat,  5 Dec 2026 03:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FADB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7pzNzmM
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4fb5d96b3so23991797b3.1
        for <linux-parisc@vger.kernel.org>; Fri, 04 Dec 2026 19:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442136; x=1797046936; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tVZ0Qgo0hkX+ka7h+msT9SdnF0YCZ2N6czq3Lvnylfs=;
        b=B7pzNzmMUmhB7MhBQeMA+8H5v/NWFYcW1m3Qn8mDie1mswtIQt3noynUmYODrEZNDK
         O2WvhkuEgNCEuwo/hwSTZ0NDIimEuRb+ZO88WCcJ6NxykraSEFPbaJ7qjgkzh4/6UTOw
         r5oVRn/b+qvvexIMat3+oqlQAu9bw+ye6W7BdpEjy+/StsqQWUwe82MyFi5N5OQDZp1d
         VFZmp+bH39iV+KlOhyRqyCw0Se6OSkd/MJZGYusE3eIx8Sg0oM9MWJCAT279L2mgnYsY
         ojUPc0IPCtaZGLrM0Ii8H9FnrpiOG/7fwZjbpA4Uqws6lLLk2cmX1mbIKEwFcYA6USWj
         elJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442136; x=1797046936;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tVZ0Qgo0hkX+ka7h+msT9SdnF0YCZ2N6czq3Lvnylfs=;
        b=Wovasvec0nZ8oaEA5Po+1c8OKRKmeBV528u04MZV5VDvXPQqIXYOzpEzhkIcwrP2bb
         nlMXdODZbZNnITzQ6ct3HEy7PMx85QN+g49YC9o7Y5VsKSkyCxvTcUgO2v79ZwsQYseO
         yMLQd/hDx9E+8QlZFZObAWqnE356Z3Sj7DGM6WdPup5UvU1PCAyP0VQwIaM4vUiCdAhR
         XauikduFJ0VL/20pu+9fvr1Pwv/NMwsAZPpDyhz8wkA6ra7sEyEqzR8QZy4rvwWDZ0xD
         Uam7+61mhIm8TADTB5inbfEk/uRuJS8JRzJMGEQYtQwUw/CazNhjFDpUpn3FBN/x0hBb
         IiAw==
X-Gm-Message-State: AB4q+uE+V/mS6g2PbQYtWGXkR/DYNsHJTFmfVCDCU8ki4M5oWysji28p
	ZiljkGy9gaj8mhCnhRH9pm+JlHIOVtwOWb7WE0ZqlTO3welWEB/Af9ETRHsi0Bz1SV8=
X-Gm-Gg: AZFdTZftjjXRXQbVYboy+c9Ick6htL3TO1VZ4eQkAAX5C/HYhD59Zw0O5VywVrmrlXN
	4DQn9b1tpCbhhHsx4uQGwUU0uvUa66VZ3czV/WAvzIz6N/vgsGisupVW3tVjiDoygyyye3zUfFj
	s/k1DCrYbyjuXxX2ymHaZadKtqugge1mB8bjokFKGUciABxvAyJIHVXvDCmkEnrLpMZLdCZ7iyP
	V/Br7W97Lo0DY+EOqEl97THrBERXceu06rSwrpUwOIEp86eImj3/HEVKmKueKzBrcAetSwF6EM5
	T8LwQT9cIkU3mzB4dB/XU3Fv4NCKOjVxiWRLJsw6KV7bUAmEm2xTLniIP2q+UXJV67JxmAdLFQF
	4QafFksUkwhFnL4j2TIehGFYv5hjWmsUUEx8rviLCoV9j117WpGip3rasEANpAyrIQlPlOv6UqS
	YAmEVkTZ7ntp4ihcbzuUmBSL1TN3C3ze0nsUXayF9/hj/0LOp442weOCEXX2bYfkAu0acirejpw
	QS374u4IQR6N/nKue4KmfBPD6fcv/j/+twDLHlHbU+RIozcjEL364alJWXiYQdkMpKDoMRK/yzs
	u13+JbZqrO6SkzUQIJ/V4OzKN0mpHaIGrX5lQXmQU6y4sxrF6T1z7mWik70NppBl82LYQALbNx1
	pTnJPhn9TkiBWlMlCTwhsP8kTmaaXK76pMfp1cOg2vYEbEXijN9ij0ssVmBFTkY4puSyuLg64aM
	tSP/+c0QfBJrox02z9BYukZBK2pSD+84x3X4unugM=
X-Received: by 2002:a05:690c:6d01:b0:8b5:6339:20ce with SMTP id 00721157ae682-8b6606610ffmr19720607b3.12.1796442135661;
        Fri, 04 Dec 2026 19:42:15 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d5c3desm18250597b3.23.2026.12.04.19.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:42:14 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/5] parisc: Fix lockdep warnings and hangs under
 CONFIG_PROVE_LOCKING
Date: Fri, 04 Dec 2026 22:42:11 -0500
Message-Id: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw6CQBCE4auQXtPJMPEBXoWwmEeprQYm02BMC
 Hd30OWXyl8rKbJA6VKtlPEWlWksaOqKwt2NN7DEYrLGnhprDpxcFg38msIzIvFVPlBuo7E4O9M
 efUclTRm/oZT98Lcu/oEw71+0bV8AVOdleAAAAA==
X-Change-ID: 20261204-parisc-lockdep-fixes-8d02e7a085b9
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, John David Anglin <dave.anglin@bell.net>, 
 stable@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1551; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=3TB+Xh2dW7Ajryy5iTiJ8OZan0AU/RE6Q5JUhF3loAQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKFO4QndQiWJ+9d/5t/a9ldo/eXt0meTA7llBDrVPx0c
 e1V3eigjo8sDGJcDDPFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMYqHyOkxaGQWF5emFummFRQ55OWXJJZk5ucV6+UXpOYVpBfopWWmlWRk5BcVpwKN0MtLLTF
 1dXQzMjQwsXS0MHOycDQ1cXZ2MnRyc3R0dnUysjQ3MXC2dDRxtTRn4OIUgLnGz5/hn3aA3fV9W3
 uubb0zVZlVKOrxvW+zdNJOqO37/q2IT+E/RyDD/0Dmrle689ex8usbRl348WDhu3c9jKVfc25ov
 dNdusOenRUA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Running a lockdep kernel (PROVE_LOCKING, DEBUG_PREEMPT) on a C8000
turned up five bugs. The unwinder one hung the machine: a trace that
started from an interruption from user space looped forever. The
machine also hung after CPU hotplug, which sleeps with pdc_lock held,
turned lockdep off.

Tested with lockdep on a C8000 (2x PA-8900), on top of my cr16 and
HPMC series: boot, and 27 CPU offline/online cycles over 5 minutes with
no lockdep or preemption warnings. Build-tested on 32-bit.

Patch 1 needs a739c9192173 ("parisc: irq: Trace hardirq state in
do_cpu_irq_mask()"), which is in v7.4-rc4.

The 8 second mdelay() in patch 5 is not pretty. It keeps the existing
rule that no PDC call may run while a CPU goes into rendezvous.

---
Matt Turner (5):
      parisc: Let RCU watch interrupts taken from idle
      parisc: unwind: Stop at interruptions from user space
      parisc: Use inc_irq_stat() for the FP assist and unaligned counters
      parisc: Don't enable interrupts in ipi_interrupt()
      parisc: Don't sleep with pdc_lock held when taking down a CPU

 arch/parisc/kernel/irq.c       |  4 ++--
 arch/parisc/kernel/smp.c       | 11 ++---------
 arch/parisc/kernel/traps.c     |  2 +-
 arch/parisc/kernel/unaligned.c |  2 +-
 arch/parisc/kernel/unwind.c    | 17 +++++++++++++++++
 5 files changed, 23 insertions(+), 13 deletions(-)
---
base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
change-id: 20261204-parisc-lockdep-fixes-8d02e7a085b9

Best regards,
--  
Matt Turner <mattst88@gmail.com>

