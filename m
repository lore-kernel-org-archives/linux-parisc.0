Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796443495;
	b=PFbn83JWc9jZzNpIm8/x/zEyWq85vHrQDaQn+O6SNIqBVqUS9VqizQWcNBiTtxuUruU2
	 J0cCWSBdneX5/9Ls2wo9MWqQuh5i6GehAPMZ6fH7txtXbE8m50VvYV27RCV65EB5F8H/5
	 oKk4iwKTKWqP4RjMOWGyLaTk833eGN/bP+kJmjsZZptJD2tYrSZlTd5n4H3gA63TrqO1P
	 wn1S6or0Y1woacMhGHXEfwjDHs6R//8ngomhAGa2Y1a50lDe/5wcdLCKOt5LY9fXMZAix
	 FFvLlBCyj9Y6u7HYaSuxApJ/kJKW1yPjgFg1s8dWwpXUCoK188XqlDJChoJ1X2VeD9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ycH+IZ+vco51+ZZltTSH9mn0BNVvyGLDlg1z9oXO3U8=;
	b=QRXjefrrDXFY9ybdOs0pgLcvTxKZUBtY8PUw3chnmAYKT4bfztOb1+ddIodIl7UJ7bsm
	 dHXwpKR5E0yiHuAH8qw26mvtyae9QivYMBCh8405JmWQmYPblgkuWmXInQMKXBOZ1DaqI
	 b+8ob3AWLz1i5pl06EXEj6GrIDoFPksYRV/fAQ/Ec4ghQ11Kgu0JvwORIl6o+E4uEEk31
	 cdecX40nsz8hFzVsVyx9MURu8kLKCJjJMBjw32KOEDnEqqirrym/WR3B1m6qvPwzg0hRX
	 jiRC6G1JeeQiL8Eii6sCGj01OeqQ63AdCjttcf3xj8pMTu1Lrny9LbYqY+fjGTMSpCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lgcuVR/f";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F81B606A33C
	for <linux-parisc@vger.kernel.org>; Sat,  5 Dec 2026 04:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F81B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lgcuVR/f
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so14158861fa.1
        for <linux-parisc@vger.kernel.org>; Fri, 04 Dec 2026 20:04:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796443493; cv=none;
        d=google.com; s=arc-20260327;
        b=KKe4G4XjQ5fziBZ5cp+BMrtHEDV2e8zOOdew3ixasB8QMlH2ucJMeLuphzrAgNdtoW
         SgmNdQ2zutbtacUEFD6OfGmWgXyJNtTkwjuJEg8ziuG6jtX7CfqUWDWjTk3cp2ec6f5L
         V3MMeh2z2m1M4sRj9qTIafA98gQguG/4OpARAB9EWykE18a/5bItitXAxtVCT9PVr99H
         NXOD6sRIG6xxrDAGCyUL9CG/k4XJNLgKZLoCgyVH/stvEJibbO9TbVafujcKtF9kuA4S
         fn4bbznmz93tzWqkmH1ieaOmi0JAA/BVJHCuedzdB+JCuB1BOIOu7e9dBYdWXWas8364
         U7BA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ycH+IZ+vco51+ZZltTSH9mn0BNVvyGLDlg1z9oXO3U8=;
        fh=DIhtBCZSzFTgA8VeG0AptFRdzpCMVG/rbiBZHktVVQU=;
        b=MwVueFdy9KZBdVVHqa4TQOEYYKQsK8ARbNy0KIB9XFQy+0eDTGJBKN6YSxj9ufHWuI
         gNtj8jS3hdaca9clhnzyNuEk9ZDZ4ZvUypXhdE6R9EB2huVPS2ciagHGUykVKeA+yH4r
         5SLkgwX4QZ7ToDzfTIdlWoRLE7BxzIX+wdzB1wxvBL+l6b7mvLCAJTGv4J6lwHQdSIZ9
         d+wIGb0W0VqBOk/YsJVb4CQKDqGyR96cLdCJAOX0DSw1P2IuIgnjHccS16mPvSfhEO3w
         nEQ6TEziaCGysiKDmrhkXVebpb+sHEd7QVAePmaNfvmEVHsvypgN/sPTCXc3PoLduSuj
         x0SQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796443493; x=1797048293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ycH+IZ+vco51+ZZltTSH9mn0BNVvyGLDlg1z9oXO3U8=;
        b=lgcuVR/f6oDvRT+vkbgdwTjePclkSPfvz/nok+aM80tES+ZHbAEHCxDMMblIX6iF91
         oZKsTwDqmo1WI+vn3Sf5XBLpFKqLaQWN1va3uxdWTvjhRrv1lhqsAGLCMm2DB8x6k+Xd
         OnD/Hx9SxPgvfblMXFGIKzfukvcO0SC/9mN6duvsbalt/fq5UfvdbxSXmYMGPow5IB4o
         gw5/mEgu40VMqGzk6j8/u6mFComXMCF2cpFstF9KR748wRFKJADOqhQAHEZi0LEhSjgH
         b05TOi2dAGw3WquJBWpzsWuiwTW2jFIePHkZjctjS/qSQYliP90CRXxjL6OLpbdnoFui
         NDTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796443493; x=1797048293;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ycH+IZ+vco51+ZZltTSH9mn0BNVvyGLDlg1z9oXO3U8=;
        b=hwv7dX7QYjEiSiuzvngdWBiwjREjVg/3BZUuiFh+wUxPtdYNshLvwh8hoHiS1OSapI
         T5ULqE6XvGpstgsSEeogEWht6hTPVIxDTBgxIz2S8NcjgaURd26skTdFdvWAhusBilXb
         nTFzuj4+R8/AYpm+3eQtijurySmKvbUf1UKi5n9pPJZin+qV0QVj/Rg9hFErSZy9i2fG
         NRdmfCkjdoR+7GiDYAfrdZF0/2MA8arxowDLh9I395uGe11EmpKNk6pBVJKotxeWRJm4
         yaR+/Ox2uyh3RqlWIK6Lg8/qsH9JsbeQa1p3yRHW2/CaOUkFeB+w7Ov4v8lf5auzxA6G
         3s3w==
X-Forwarded-Encrypted: i=1; AL+hErGjDqpLpzI6i6CT+lbRvx2CyDrelcJm8FAX4cdD1dsmMKnpq0Se0laHodjM+h/LdfA3XpZaDK+pmFa5STA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+d2Sijww7SRPoLXfNJtcNrU0br3OlVAU1EIbEtKM4AE/P5S7L
	5yuuD91HLqNziw0jNLjc6RRufqN5anyP/DxQQW6sptRKM4YCb6QlJ5Ii/5jIAfqxKU7lUILSJ/K
	CAkvg/v82HDlFkWkyLoUDq6AGcyQoc8q76zLmY+hb9w==
X-Gm-Gg: AZFdTZc16OkFdQdhwIR+EH9xdqIAFOrkWddy7yrBvJ4wRDB0DPiYDRT9szvOolKI368
	aMSxkR+Sv1Y5v4fuO+i25aDcQUuj1Iaq7DGKA+FaKHK0t6YruuQwt0EG0yPS90eAmt6TS8qUVw0
	Sgx5b2RbaOUb83Ed0eiYcFGQirtI1Z80DHkJBoy8qf7l1dmJiaaBSMc6Np0xEWYLae8ajP9Cgsu
	3K/lMlXg4AfT7aLfVAJSBF24MvlIh1zQxVq7ffLjCVi6qLFm/HyOhwD3RGENu15w42nJRf1v/v6
	zXMpFZtG2Er08im3G8Pv/0LClKWLX4wEluGGuGZMrPzzF+fJYBkcjCpxQdsYdlQbM8MhWFZSvZ/
	xbvdYkVOKiDxWntISpcl4auH/N2l3rMh3H0XtZ8Cbn2hyoYmiH0IFXkavFsLu6XAQhof77uiF/Z
	9RjfQibZvM4S4wU9JgygIlV7GdYheT7JUymgLs54YF2vwxczU5tM9b
X-Received: by 2002:a05:6512:3f05:b0:5c1:49fa:a741 with SMTP id
 2adb3069b0e04-5c3861f4118mr895674e87.51.1796443493125; Fri, 04 Dec 2026
 20:04:53 -0800 (PST)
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
Date: Fri, 4 Dec 2026 23:04:38 -0500
X-Gm-Features: Aa3M54oqWYUuYqYxHPKjQvonLnv37SmKZH2uNv-2KrihtqzbbQYcc48Sj9M5zOA
Message-ID: <CAEdQ38EEBEBO-JFxb_k2xbd__MWqoSCeTdz1KdwVALk9_YGYyQ@mail.gmail.com>
Subject: Re: [SPAM] [PATCH] parisc: Mark cr16 clocksource unstable on SMP again
To: John David Anglin <dave.anglin@bell.net>
Cc: Helge Deller <deller@gmx.de>, linux-parisc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:22=E2=80=AFPM John David Anglin <dave.anglin@bell.=
net> wrote:
>
> On 2026-12-04 2:23 p.m., Helge Deller wrote:
> > On 11/30/26 04:36, John David Anglin wrote:
> >> Hi,
> >>
> >> One more data point on this rp3440 (4-core 800 MHz PA-8800): I measure=
d the actual cross-CPU cr16
> >> offset by pinning a loop across CPU 0 -> CPU N -> CPU 0 and taking the=
 minimum round-trip sample:
> >> CPU 1 vs CPU 0: offset =3D +799 ticks (+998.8 ns), min RTT =3D 150558 =
ticks (188.2 us)
> >> CPU 2 vs CPU 0: offset =3D -1055 ticks (-1318.8 ns), min RTT =3D 13901=
8 ticks (173.8 us)
> >> CPU 3 vs CPU 0: offset =3D -497 ticks (-621.2 ns), min RTT =3D 150542 =
ticks (188.2 us)
> >>
> >> So on this SMP system, the cr16 counters across all four cores are ali=
gned within ~1.3 microseconds
> >> (down in the cross-core migration asymmetry noise), and the oscillator=
 drift is only -4.626 ppm.
> >> Downgrading cr16 to rating =3D 0 and CLOCK_SOURCE_UNSTABLE on SMP syst=
ems without a secondary 64-bit
> >> platform counter throws away a 1.25 ns resolution clocksource that is =
synchronized to ~1 us across
> >> cores, forcing a fallback to jiffies and breaking ntpd (which also kee=
ps the PDC TOD clock updated
> >> via 11-minute sync).
> >>
> >> Thus, if you don't have a local high-resolution clock source, it's pre=
tty much a requirement to run
> >> ntp or chrony to maintain clock synchronization.
> >
> > So, how should we proceed with the patch? Apply it for stable?
>
> Personally, I'm against it as it stands.  As I recall ntp works with jiff=
ies at 1000 Hz but
> that's not ideal for machines that build software all day.  So, I don't t=
hink we can mark the
> clock source as CLOCK_SOURCE_UNSTABLE which forces jiffies mode.

Agreed, and thanks for the ntpq numbers. v1 can be dropped. I've sent
a v2 that keeps cr16 as the clocksource and corrects for the per-CPU
offsets instead:

https://lore.kernel.org/r/20261204-parisc-cr16-smp-v2-1-819145a4efae@gmail.=
com
