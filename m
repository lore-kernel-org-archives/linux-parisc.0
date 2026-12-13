Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184206;
	b=5Dna1TVsgJBT/Er/023fW3pKZCWZ8aM3kjNHuMHi1W8EgU3uWQvjpk9Zw94XOtELi1Qr
	 kQQKY7XaxOkzxoexmlZBTdlyIszWA25NiojjBYAi9nyphyguF3LVLpPtxisn+stYmXP3H
	 cKZ9BtRRzWLgVz0N5h7sPavxsmRlbATAe1jrSeamytYgLTsPMvaEP2jXnQ85+WDLCJBfm
	 Rksp8qSDU9HVU3wzWOl28t1JNetWR8BXH+aFw9qhviLZllX7sYCWox6gUb81fdRQ3wX63
	 co+wLddTtPnM+p0GWASbvu3BTcShhNX6CGhnm60jfu1SyrAUZEVo+t7cN9XaRWbjp9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184206;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LwEDPpxKIVCbt+6e8x9Ifoo2SOvGHSMko+8QokA1GHo=;
	b=lsEndYGx0ud1UHQiyrFNru5tQDexZ8ucGhJXISYlnJeXmAFeXppTBT+K8hj+kl5icncu
	 7pOFcfuBjmAo4Xh25og+1Atx7VVIJvbhjaf5vbiKfB9n9W08M7pt8xMoEMlDR2bB/Yas4
	 PC6Z1faqsuPw+Hd4nWLSH5uMGRRUVaRQIKQ1V+aJoYONrNOepFcUSvPCMq8K4d+6BLMKC
	 tCdVrBJyJMy47/jKRqrNU+sJ3TFeZ3CZdMg7R6XdDotNjo9JYqqu1fW5XAGX8SJUjYE28
	 mFPkoEOoVC09gMcAVKxozk5SU58KhbS58GPNHOoVTt9oT/656BXxEi1geMP4o3NNDrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKqsnluM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF347606A327
	for <linux-parisc@vger.kernel.org>; Sun, 13 Dec 2026 17:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bKqsnluM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CC6F1F0156A
	for <linux-parisc@vger.kernel.org>; Sun, 13 Dec 2026 17:50:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184206;
	bh=LwEDPpxKIVCbt+6e8x9Ifoo2SOvGHSMko+8QokA1GHo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bKqsnluMsGtmaaozT3Od1iygDYcMUiyuHeiIRSe5J1xfXUtDjDTLZBAhppYBBDhQi
	 ENN2s1p2ohS3+Cx9/ZibcVAc4OaYd43dSdAo5gs4GgejWZAqiFOJz80E3O/NkKZNOr
	 rTJqUes4ujubFppIZbPTCjLl/btPl/CFFnw/4TZOIt6Tc9JNjEPFcGgiJ2/cHo83Fp
	 0HrSw4B8BenH5qYyAS/FZbA8lfJsHwslUp3+J2vSRYmupNu1k5tDSuc13yyvv7SCF+
	 TfSIE0btSujzzr/IMbINxedy1yzP4XIR5VgzOqqNj8aA4suvekT0hhiVh7zd441Z/X
	 hzSzBiE4PC+PA==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso27106821fa.1
        for <linux-parisc@vger.kernel.org>; Sun, 13 Dec 2026 09:50:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErELEvTlPgKY0Bju7M65uhPITEFXKa5/iw6AXU2fIEiia+59TUrkjNbFXbpjWnXi/pPF9oUXDTTCf9pw6Mg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6nC6ckbSmFzr5ZlqEuKRDerxfUElYFugw7whV8mWWtSsaHMSq
	90lAvEKFpsMoeqJp3LKmgo+vs0+W5HjLIxSqR7UJa9fIYMzTZVpZhhOjYZn3GpNauqpmHdbeAam
	eexqjpV05wSgSdD3ZZCDk4/jDlptJZb0=
X-Received: by 2002:a05:6512:3988:b0:5c4:fead:5f44 with SMTP id
 2adb3069b0e04-5c51897d2a9mr803417e87.57.1797184204701; Sun, 13 Dec 2026
 09:50:04 -0800 (PST)
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 13 Dec 2026 18:49:52 +0100
X-Gmail-Original-Message-ID: <CAD++jLnKsVYxCqiFr9pPkbHub0Z5fdfK29K-ypMPf78289HmNg@mail.gmail.com>
X-Gm-Features: Aa3M54pBdl9smWHiW3OlXOWjpjz4J6j3sfxL48ZyrOAjWYafW2owQfghjacFUYU
Message-ID: <CAD++jLnKsVYxCqiFr9pPkbHub0Z5fdfK29K-ypMPf78289HmNg@mail.gmail.com>
Subject: Re: [PATCH 00/30] ALSA, Input: Remove obsolete gameport drivers and framework
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>, 
	Andrew Lunn <andrew@lunn.ch>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
	Vladimir Oltean <vladimir.oltean@nxp.com>, Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, 
	Simon Horman <horms@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, 
	Dmitry Torokhov <dmitry.torokhov@gmail.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>, 
	Takashi Iwai <tiwai@suse.de>, Len Bao <len.bao@gmx.us>, Ruoyu Wang <ruoyuw560@gmail.com>, 
	=?UTF-8?Q?C=C3=A1ssio_Gabriel?= <cassiogabrielcontato@gmail.com>, 
	Jude Gyimah <jude.gyimah87@gmail.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	"Borislav Petkov (AMD)" <bp@alien8.de>, Arnd Bergmann <arnd@arndb.de>, Hemanth Selam <hemanth.selam@gmail.com>, 
	Zhao Dongdong <zhaodongdong@kylinos.cn>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Runyu Xiao <runyu.xiao@seu.edu.cn>, 
	linux-doc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-sound@vger.kernel.org, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, cocci@inria.fr, linux-parisc@vger.kernel.org, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Julia Lawall <Julia.Lawall@inria.fr>, Nicolas Palix <nicolas.palix@imag.fr>, 
	Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 11:03=E2=80=AFAM Ethan Nelson-Moore
<enelsonmoore@gmail.com> wrote:

> The gameport is an ISA-era analog controller/joystick port which last
> appeared on sound cards in the early 2000s. Its analog nature causes
> issues with accuracy and calibration which were bothersome even in its
> heyday, and it is unlikely that many people are choosing to use it over
> a modern controller. Furthermore, gameport to USB adapters are
> available which do not require specialized drivers.

I have one of those USB adapters that I used with a Wingman Extreme
joystick for MAME.

It *still* requires very tiresome calibration every time I use it...

So the above seems to give the impression that a USB adapter
solves some problems related to "analog" joysticks, they don't
really, the only problem they solve is to make it a HID USB
device class problem.

But that is indeed nicer than trying to use a gameport.

Yours,
Linus Walleij
