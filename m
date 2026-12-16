Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797395545;
	b=OXJFvf9H6y0cAySTcdXC9R626ijMfnRYtrOyOiMZ2Cwd/TFAOB/dWgC/x3pwXUZ5TVWc
	 W13Fiq82tYCIbEq6YhbUv/m+JQFm7a6Ie7iW4pL4+oK1RTluid51EOsdQzkpjtmmwsUMc
	 Sies8jGa/7Zkglz9n1rHyQrtjjWNPuerGP7KYKrikXS+peN7eBcE5D8jUCiAMwsoMZdaM
	 FFK49j6JxevI0rwiaJWz0jcNkxhlsp/oFt4uTk6z8vOoiR4XdgeJ/lAdTc4x/iHcJRCa4
	 M2DFDKl9glIiWxWejFwM7zlvh0vqJf6kFKU8YvQjxWh1tJGuK8WJF/j9sA78ULla/Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
	b=eVi7MnoVOyJPzT/7ucl94Jap65lyzImLIyxuj6WLBjiDEscJm2fOtqs1XEv092PQICwz
	 NROilaJltc14vxM22t2aci0p1WAALyLZxA21k3S6vzaeVf4k4IWjlGXWNCHZosdrbp/38
	 xDiTuAuRcATaf3DMjkQoF+5VnMJunfq1UPsam6GFPCCPxK6STKk/zdtIQdEc5qxLrq3gV
	 lgTfPiAy6qvXtKCXWCzHb20kxNiV5ll3uS2URjxwQSJ6/TlirVBkaJaAZpklAqu5k8c9v
	 uaajcLqWjbp9/Y2Js4TbWVAUvbXiYLs8kA14LnECXGZ1DH++jb0nr28FTkjzhDKWI4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi3rXQKJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE318606A321
	for <linux-parisc@vger.kernel.org>; Wed, 16 Dec 2026 04:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE318606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mi3rXQKJ
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-93f2f2edb19so140777985a.0
        for <linux-parisc@vger.kernel.org>; Tue, 15 Dec 2026 20:32:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797395544; cv=none;
        d=google.com; s=arc-20260327;
        b=iQUvJdr6Kg/UQuYPxtY20yOmpZmLH07L5YtE9rk7zUSqsddafzJNKlQTDMKICOyUov
         haFptsfyNEbuDBexUSfMNGb8xEOsH1ivwmzFzgDisuoEUkc+ZMfv8rGQ84x2gT85dSEl
         MwENC+ZL8JBAzAZcj5fGpxzQjYhl6NBhTGcH+DtnmWGUwdfy0oN6V6RSUOBT9UJHw1Rn
         VdbqZtIl//7q1TeIfP2zQgQ7klKyVNoHrwTjZOvbFhkDAXXJeebLBQGRfFMUYgxX2XFs
         tugRJ4udeFPkp/G3tnVEzCunjAw8CooaRsS1iGXQTqihe7pRfdvPLANaQJUwNxIsTnfA
         Islg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
        fh=HqSNl+gE8YHdf2dv3ooGtnLZqsdOqu24E1WqzhrYczM=;
        b=WY4S668fb14VIiA1VMzGhyanWi8W0ytrcHkwys8sivl80YCr4A599F4hxQSJCJrq5n
         i2tkFsN15bI6COh0ITheYKizs9HpYmFU6Mp3uPQn9GdiaYIHZsXU4KDSPPyiUzZbBz4a
         +QdhdlR/h7+o5/Khot0QY7BhbiJ3OiNrEq+TzEJW/cmbC2D2EEpnpyHUK9F5ZgdXzz7S
         /hG2sFGz+GdJFyWGbDx3qrCGrhLxidL88XopMxuXCpTMU7bORSy3PIrLd9P0g/K6Ga3t
         sRMGL/w9X+zkyTCcwq/caolXchgvc0ekl37T1HC66kx/4SOeGNY/vZ8GjMTvGs5KQ/fD
         AMhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797395544; x=1798000344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
        b=mi3rXQKJlQP9QrVlPrg/xVBYdI+uQrNp+I94SGmn9N96ef+C02KAY5UxvzPtvnXB/o
         gxUgp3hY1rK4oUHEuj3D8aPOKZ/FqqhFP7TFj/5557zVGFbQGxSswhbFTMqLsEmF7YWn
         I4rgdrka0jrZNuSHXZGBTAmnXEE46dZgg3jSyQMJfNPJ1BNbt0a1pM7KmJO6DNV22P6b
         GdRZ6szhbtv5mt06cTxCrhWVU85SqHQ/esMUJFqg/jC/9XUUFdiyNLKc3/n7uEk48cAV
         vaVYBICXOsi82xMAlbBuHfJ7ESofcr5vtHWTLV+4ahwwhjiWRLkJnNWjWAI2YFQXerq7
         RyZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797395544; x=1798000344;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CgWv6Sj9dku5c0wYlmhwtpHHnKBODOFyw5o/ztrqyzk=;
        b=AKnLo+Asg7xJJacQav9dKogSsqv0+I2nSDP87xQEF+9zhp0V8W5CUaj0RNWoCm8eLy
         c4YllBKMB13sb+PPoSY9tTDDhSabrZux3TeFl3aF7tbIBvWLPJ8GPpLuHA71SwrA+D/U
         Ocf+3KXiMLaOV1VNelY9GFd9+wLdbif5kdTpGnKdrStiDvhLiguyVlWbMpBimVOmafdq
         S+8nlGqxFXh3SySGmJ+mJ7UM71PhAGpDjNr1epL3/seOdykSF4Fv5W5X5xpF+iC8Kwl6
         Bb5eRcn9Yoky6v6D35hBbshUozHqUDjq7I2O4lVavX0NCUhq4Q4zJGcxLv0VDb3pxd2Z
         /dOg==
X-Forwarded-Encrypted: i=1; AL+hErFEBvKEz0TqU8+FR6UNOoC9NMMepSUkiefF4haURxrcPCGM/HpC7ahi3GkF/UqAph/TIdVGcZO5sAMOnTk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMCXmJ6zknEvwfwHhxDiU7wgMAwVHfJTB4tn3ZLOc440DyZLck
	DcrHVzpES7sYzlYvfWgSTIQjmFrsMZiIVIBjmHcmhrqO0EIQcpkc2Ffdu88sNO6ihgSvChkYul7
	hyxaGMjJkRKn9JaxVsduMgbYPfuyuF4c=
X-Gm-Gg: AZFdTZd5mLymbwSqJgSdBCHl2jJ7bt6Ej1grbf0g92NlT6M4TDC8AqQM4KRLC3V+Toj
	UTDEp2JsQU8Vta47kTi5b3kWgTpLNE1rt4jNIBvouXmtlf2GjF0qenAZfsgo+TU+oKjiq137SzM
	5UdXJtvDjnVPUBlOOqnks6Ywks2M4UjQkJiTY2dYI427O6Izsi9zh07MsrRUbeM7EgOazEAt6u6
	b2A7TNYxkkIxImoN2gZSb9MAT2eNcpRcCZL73Z83Ax3H7/PgkWDuogLJrBGfDw2a8v6S9zJuiJl
	1DbIHdiN5xOqrqydKSy/IwJXBLVDDGpm1lyiOfBRlLqRLE2To7pYmmDfOGSPG+auLNoup/M0DA7
	jH/02nBBG0H7EYKE0XsNPJyRnlrwHXkkkhtSpIldPCeIuvdemPT95w+L7O68hKY3+2EGBCiT4jy
	YtNZH9ja4LW3JLCLEmAsfxU0HcLmlqE18f9zxDF9cyWyDroyuDXWCEgv+eo5ctx51QMFxH5EkVa
	h3G
X-Received: by 2002:a05:620a:4555:b0:93f:309a:ba5 with SMTP id
 af79cd13be357-94d4924aae6mr293779585a.47.1797395543612; Tue, 15 Dec 2026
 20:32:23 -0800 (PST)
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215230446.22864-1-deller@kernel.org> <20261215230446.22864-2-deller@kernel.org>
In-Reply-To: <20261215230446.22864-2-deller@kernel.org>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Tue, 15 Dec 2026 20:32:12 -0800
X-Gm-Features: Aa3M54opUf-hyIXmyc4DR-HJ4kkNgukHaa3crb2MZy25ESURkyH8qGZxXGTV4_8
Message-ID: <CAMo8BfJ7AO9JYe3uG+D1tSebuq5TSd7jCytH39fkSzvvROOoKA@mail.gmail.com>
Subject: Re: [PATCH 1/6] uapi: Fix struct msqid64_ds for big-endian architectures
To: Helge Deller <deller@kernel.org>
Cc: linux-kernel@vger.kernel.org, deller@gmx.de, Arnd Bergmann <arnd@arndb.de>, 
	TAKANO Mitsuhiro <takano32@gmail.com>, Andreas Schwab <schwab@linux-m68k.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-parisc@vger.kernel.org, 
	sparclinux@vger.kernel.org, Chris Zankel <chris@zankel.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:04=E2=80=AFPM Helge Deller <deller@kernel.org> wr=
ote:
>
> From: Helge Deller <deller@gmx.de>
>
> The comment for the msqid64_ds states that:
> "On big-endian systems, the lower half [the 64-bit time entries] is
> in the wrong place."
>
> This is wrong and does not reflect the reality.
> Every big endian architecture in the tree has an own copy of this struct =
and
> stores the 64-bit value at the correct place, which is that the higher ha=
lf is
> stored first at the lower address.
>
> Drop this wrong statement.
> In addition, add the implementation for 32-bit big-endian targets, so tha=
t
> upcoming patches can drop the architecture-specific headers and switch to=
 this
> generic header instead.
>
> Note that this patch does not affect 64-bit architectures since they cont=
inue
> to use the 64-bit "long" entries.
>
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: Arnd Bergmann <arnd@arndb.de>
> Cc: TAKANO Mitsuhiro <takano32@gmail.com>
> Cc: Andreas Schwab <schwab@linux-m68k.org>
> Cc: Geert Uytterhoeven <geert@linux-m68k.org>
> Cc: linux-mips@vger.kernel.org
> Cc: linuxppc-dev@lists.ozlabs.org
> Cc: linux-parisc@vger.kernel.org
> Cc: sparclinux@vger.kernel.org
> Cc: Chris Zankel <chris@zankel.net>
> Cc: Max Filippov <jcmvbkbc@gmail.com>
> ---
>  include/uapi/asm-generic/msgbuf.h | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)

Reviewed-by: Max Filippov <jcmvbkbc@gmail.com>

--=20
Thanks.
-- Max
