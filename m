Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796443956;
	b=weBU9jHeHirYJqXH2VWEDt/7idFctYtLuX87Q2E7Kw9EEsJZJgtUgQv9sGPZZSGuzX/3
	 nZHp29YkRy8dr9ZxLygw2IdWFnZVDwPIaBI6r/1qfefo1YOGDVIm7mligdGt1BRb3sdEV
	 JfAmzFxH4FAZ7xhYy1D7GboU+VD+BROogY20YfhFFrVRO2Gy2oASymywXac/s6hbHb//s
	 PhipWjZUilAYN+DPfRV54ZFySRESlylczYNDDoiUUn7KzXdx+cSOo9bDTLQQniOA6un2/
	 bH0/ALVznG2Vv57Wps2ShhGg64FnHcVuLf06CUUzEJG2G02RUE6CZKOY1bqUSxNW0AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WSTzmuavZbIKifI+jyzquCSUc6qUnjVoK+FGV9eKmDM=;
	b=H7MIeXUjYHT2P71mSJOsBiW+353nbvcCUjbkWdqOXaDz84e2tTJoho1Ahxh71zrhUKPJ
	 LAFy2LQr8+FWZSPaUtF0aQogwARVrFznfxc2a2uIbD1k61KdZRnccYYFBwbptljgdOks0
	 aRcIun3sovwE3DCdeDUoxn4f5nNMNdAPWKVn4BCJfRMQ3qGMLQ2QtpJeZD0GvrYXuEGUD
	 44Hx83dJRMuRnmXbntWyEx9DOqrY/p7ComezCsXUsi4oHB+IuDLHHh/t6r1OPJEsUCdi+
	 Y3qZ9FH6Cb1B1DqZihETx9RWqc3dxFi5JeBt4ht053xuCMH1bfMAPh82Z60zDsLZZSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kECmXoPH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EDE606A336
	for <linux-parisc@vger.kernel.org>; Sat,  5 Dec 2026 04:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22EDE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kECmXoPH
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c1c0c8d61aso1213747e87.1
        for <linux-parisc@vger.kernel.org>; Fri, 04 Dec 2026 20:12:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796443954; cv=none;
        d=google.com; s=arc-20260327;
        b=VcQTiELsZR9yQ5hvSO3keEVJxQ7ayEgHiG2IctiUO7uHTjtob2fqX+UgOcJhKr8K26
         MABxh7WxC6ea6lU40Ksb6enm62IPDtljvy39ySFFZcLjbanNmRelSn8RDAZpxqcIzOa/
         XY35xwGlpnSP0LT1UKV1ZkmGR6pqB6rbPMN+8EwYyaOvhayno0+J70Kqa5myrDI5m1TZ
         4jSSgc7C3G4Jgh5gsDGV96ZrDDQFnZif8S4UdD611hxVm3ZcoyooCRmjYZ7Xz0cw26Lb
         gnrQOSivg8xYchU9kc4zUtyWJSVUjzoEKdqargVo3gN8vIS3MfxElGzG5O4nU8SBOnk0
         Dl9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WSTzmuavZbIKifI+jyzquCSUc6qUnjVoK+FGV9eKmDM=;
        fh=dzFLXosfAXopRcv40frctLhwVSb537u7tZuYimsRums=;
        b=E2za80DCjcm935+C/NvtRqSJOWSuya/fL0cQdd1MLmgwc5w7rB79SK0osiWJ0PLCNB
         +yGcjAWezJDd0YxfB/SYVJXZlnBB7haHK1dTBESLbnKppHhl5PTHJf33qyFYHfMZ/LSe
         vMBBezbLZT+Pj0V20/PXLZU+wdsKXzvcXVcf0WFhpN5nA+QInYiod7ZfHSVQR2uimc3w
         I2sNfVke/82b5NjWmo8WzH0ba53DOmzg3XWaKnaobGBW0dknolI7aTUuDOhVW3j8lUZk
         9mpb9nou7toISwNa/s+F3m7YgxeAWmJFKS+EQ7U8Z4Vj097/n8m8v8jSkx3Q1Bp15m1O
         V/VA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796443954; x=1797048754; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WSTzmuavZbIKifI+jyzquCSUc6qUnjVoK+FGV9eKmDM=;
        b=kECmXoPHeUSaIuSDG3/HLyDzufMfMTdqimT9zR5QglPIwtLxPb2hj5DmfDhGv76Dt4
         5M57xhKNlq8uDCOA4lRgKK56bBlNTWu3t+N83ZZeOUlXNyaQGjGrEMxe3GhmEPfMHX+p
         eq63urav1XBPsWGI5RtP7OhJ906hCkmQegrUmapYbS+J7qXxquF83/FATDVmlVKyJcAT
         Tp5rwQmtrMnhIMcWLXy/1BJjncW3B2jzlnXlgK7VOHW0b6X3ekHzgoYnr9JR3mtszOkb
         omTA0/dPjUlTBMNld+No1COBCV8cESHuJxMkXVQAtYGzbGKaGV4m2iFRMjfxIv0uuJqy
         zGAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796443954; x=1797048754;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WSTzmuavZbIKifI+jyzquCSUc6qUnjVoK+FGV9eKmDM=;
        b=fPteRm6dL87SkT1VMtgp4fuANBXgB/6rhfV5F0VH80SBmk88FL5BUgk/zbqEft6QxS
         jrp7zansVCt/uF1cNZCut7TNEc1cLQBn05y74RhcLZMY2585umjfH/eSZNtBW1CLvd9b
         e2ugBD4eGlHw3ia/rt3UrM4spFJar3dL7KG/BzSIfFkHL6pgw7a1XENoL/3x1HApL3X2
         OHz43A+xXsrNJATny9EahHj7L1bNQDQ2XNDIYkHICGFyYDZB5RqV7B242u3NuBz3rdHT
         Mla5TNd7itIcrRxeijWTbnyIEMBkctauAwPwWbXDiOVCGHfSw05IyQnYiwbSZBEShioY
         Y1Yw==
X-Forwarded-Encrypted: i=1; AL+hErF7akNR5LaiQv/f9Hi6JJ32hHaeYh+x1clDTvkVSSRR8nuA90/KHfmzXbcFO4XbgRAS3nO1XsTPwPrQ40w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUFxnnxpRXu43GeWCnwTqPHTiaU5MSJXfo0AIVZ0zf/lB2sY8V
	zyHa2Jx4RwjsE0XehWMBkqxWP5kUdKlJyRsi9rUxLuL693+PsVb7saODQpdRayrwRkXwPfgKUBB
	4RucyDb+L1DpKl/zj9MIu1NxtLo7Cv3k=
X-Gm-Gg: AZFdTZd6IHZndkjGjHHzd1Css/SA+Qq1Dc5q6zXJRZ/9wSwXg3IMAT+I73gzWOzRTl5
	ymhfqwbmteD+lmHrZ2JRWldisImbMi3vypYcNLCni0RPVhjgAPRGH4xG62P2imEXq7bSC9U9EC8
	JlS34s6XaFN0cD1U12d3H/W7s7Zdb42RAEede4/MJASIsoqiyx8znPJoyxEf4o7Ok5oD9c8l1Jb
	QxjCcDA614ysTK2VIXRdcGs5XtN2ZacE7Z4jZVTQD/wfRs0VEECJFaNl/DDQkCOb9GTu82wz4M3
	S6K4duLuOzHWX1ZaytxqsgJb2w22VmZHB2TBNwCUEt8bc496bPjn8Ao8x/vNm6B8jcmgMZ8jVNM
	HZ1UptZf9N1ovio9N9xguh76vxAVWWM7fruTKkTQrdL4m7EUnLAh1WOzV0mjCCI+Y0tzAEI3z/V
	apMZf6P1hXFTJzOyrX+bEEA3EAxy40OgKJRc5o3GA6rPZ8Pr9phHbI
X-Received: by 2002:a05:6512:32cc:b0:5c1:57d2:c1bd with SMTP id
 2adb3069b0e04-5c386171035mr1036544e87.25.1796443953982; Fri, 04 Dec 2026
 20:12:33 -0800 (PST)
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-parisc-cr16-smp-v1-1-fb8e1f730eca@gmail.com>
 <a57a5e11-8783-4c48-8473-1ad93063c6f8@bell.net> <352933bd-45f2-4201-8643-dab000f70e66@bell.net>
 <089383d0-c045-49e6-a880-7f7af15b9cd7@bell.net> <fe273cb9-43c8-4f3e-adf8-dc075f56b40e@gmx.de>
 <0977d4b3-5a84-418a-8e85-fd12f10c42dd@bell.net>
In-Reply-To: <0977d4b3-5a84-418a-8e85-fd12f10c42dd@bell.net>
From: Matt Turner <mattst88@gmail.com>
Date: Fri, 4 Dec 2026 23:12:21 -0500
X-Gm-Features: Aa3M54qaBnjBvaf-xkYKG90x0Zk0alPXhrVqGp1QshvKncDjHeVAmNL1WAsk8cM
Message-ID: <CAEdQ38HzucmB9_4D7+8Pc0Zh=VjQpKtfZKnyKc68MV8CMrQeRQ@mail.gmail.com>
Subject: Re: [SPAM] [PATCH] parisc: Mark cr16 clocksource unstable on SMP again
To: John David Anglin <dave.anglin@bell.net>
Cc: Helge Deller <deller@gmx.de>, linux-parisc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Oops, pressed send too soon. Here's the rest of the reply.

On Fri, Dec 4, 2026 at 3:22=E2=80=AFPM John David Anglin <dave.anglin@bell.=
net> wrote:
>> Maybe it's also a possibility to check how C8000 firmware synchronizes t=
he cr16 clocks
>> at startup and implement something similar in the kernel?
>
> As I understand it, each CPU has a cr16 counter and all counters run from=
 a common oscillator on
> workstations and small servers.  Maybe on large servers, there is more th=
an one oscillator.  At
> startup, the OS reads the TOD clock and initializes cr16 on each CPU.

As far as I can tell, firmware doesn't synchronize them, and the OS
can't set them either: mtctl to cr16 writes the interval timer
comparator, not the counter. So v2 leaves the counters alone and keeps
a per-CPU offset that the clocksource adds, measured with a ping-pong
between CPUs at boot, when a CPU comes online, and every 60 seconds.

> Without ntp, etc, I don't know why the cr16 counters would diverge after =
they are initialized.
> Maybe we should just use one counter?

They don't diverge here: they start at different values and then run
at the same rate. Over 100 minutes the measured offsets moved by less
than 20 cycles. On my C8000 (two PA-8900s) the cores start 0.5 and 0.8
seconds apart within each processor and up to 2.4 seconds apart across
processors, so a task that migrates can see time go backwards by
seconds.

A single counter would need an IPI for every clock read, since a CPU
can only read its own cr16.

> I've never seen a problem with this on mx3210 (rp3440) or atlas (c8000).

That surprises me, given the offsets above. v2 prints each CPU's offset
at boot, e.g.

  cr16: CPU2 offset -2646389596 cycles (reference CPU1, round trip 852 cycl=
es)

If you get a chance to boot it on atlas, I'd like to know whether it
shows offsets like these or whether my machine is the odd one.

Matt
