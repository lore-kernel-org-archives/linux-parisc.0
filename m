Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.71.212.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009819;
	b=rkBLtHEGUik16FwG0b3ltegIF5lbU4GO6ELjqATua7O1H9uTfN1THfdB/pYIjIfsZAvf
	 7WTU/K5HGTPse/CDohAXOYAnP1F4hJIdRpipbqKgTyILzA5/eD/RFiflzLY8LOPpcOsny
	 s8hPNstWHq1jM6BEk8RBKLZa5jv3AiyVKVPQxq+R5cgzLSJu1wm4hdOgQfBy2FhVqzLzE
	 BUj3/NPlg3q+axDh4yz27T3dTD6bMR+BviaDSf5UVTN48lSzSRRihlj05qUcjKtZ9lB4J
	 PltSo+D2ifML3NHrrUsPDjFT+fgqg48K+DOQ1allzqhMYzdKUqVdTd+xav0EfnD+jRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009819;
	h=DMARC-Filter:DKIM-Signature:X-RG-SOPHOS:X-RG-VADE-SC:X-RG-VADE:
	 X-Originating-IP:X-RG-Env-Sender:X-RG-Rigid:X-RazorGate-Vade:
	 X-RazorGate-Vade-Verdict:X-RazorGate-Vade-Classification:Received:
	 Content-Type:Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:
	 Cc:References:Content-Language:Autocrypt:In-Reply-To;
	bh=a7Zz+RKKy6CgNeGiH7z1EMBFJm1fnKGNfoH6Zul1vK0=;
	b=M7aoeVo4Pm48m4dUqTUF5gENkSA6ik//KZaE2IEfHT++8LJPgYFSuxUgLsoR+7MlJFL6
	 9DTn2QUOBT+DcQMzS1KkqfecM9RV6pdcH/zJKt1vjbdS5P3RT3WSHv2D99UNtwhzAdOR1
	 YihxjZMFjkZJvomRU46XPCgUOJz4q3Vr392swJ41xb120Tje22DgawjX7u2E7oMrqE1G0
	 s2PsgP6U0a4HducE1PwqThiN+W8ArXQuHir0eEoT//o3IfAJ1HtuItMKuPGlJcrQLntTK
	 lnzqe9Vp07FXatbM9cwvLhHF8b037MzhyVTZrni+4U+sHLFH/6uUy1DYpcq4D+HYhJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bell.net;
	spf=pass smtp.mailfrom=bell.net;
	dkim=pass header.d=bell.net header.i=@bell.net header.a=rsa-sha256 header.s=selector1 header.b=InLWBsxQ;
	arc=none smtp.remote-ip=209.71.212.43
Received: from cmx-torrgo002.bell.net (mta-tor-006.bell.net [209.71.212.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AF0B606A31C
	for <linux-parisc@vger.kernel.org>; Mon, 30 Nov 2026 03:36:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AF0B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bell.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bell.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bell.net header.i=@bell.net header.a=rsa-sha256 header.s=selector1 header.b=InLWBsxQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bell.net; s=selector1; t=1796009818; 
        bh=a7Zz+RKKy6CgNeGiH7z1EMBFJm1fnKGNfoH6Zul1vK0=;
        h=Content-Type:Message-ID:Date:MIME-Version:Subject:From:To:References:In-Reply-To;
        b=InLWBsxQq++AusJ6H66Aj4TXtW+6qmM0ura9dlmBspBLz/xQW8MRBEGaarLCRDD9Yhoe5DTQMJuw2t7INyBP9iEa7mrH78HpRAlRdjnQEznSHVOetpaBMEpRcnX717z493lRvoD2kBPah8v2qZNea5y7qhG4rsFLomHi75P513HcaUGtnfwXrV4Zyf+SBG/xjCao/Ov+DpzgK1OmSa1FIQdyTK/hefuPnM20k5GR4K/akMJrJy96OsdJILwDVVDrUvfjXPL453zW5KoCPeHLzGU99ymWufz3TgwxZMpPET3TRbmbgYhccWe6GNXykbbYPlHtxKou+HuzV+aJL8mBBw==
X-RG-SOPHOS: Clean
X-RG-VADE-SC: 0
X-RG-VADE: Clean
X-RG-Env-Sender: dave.anglin@bell.net
X-RG-Rigid: 6ADEE81F03AAF213
X-RazorGate-Vade: dmFkZTFNQUqtb94FHdx0ZSskmUMFp2KimAIq4DQrt8Mpp+64FkuT4FHfbVZNQnKXfBVcEr2NBKkpWH3K8E+ArfU8ntv8Z4VQ/hYKe8GvdeQMIV2fZOLXlesdJOhtwlCrLW6v8K3bO+x8Ma+zOFy8H9QjzaFEvU/y4TwJ2y4XP1frD0Fflz2lgKho8XGb8OFDr8yqOrgk2d9LIaQJuXT0x3TBkjrRsar3Hd9j8gkg2esIHy/MfJPUchfdPlQLSnIOdl/tRCjuqQeJ4qJQLRL0wCuBpA/BDc9X7JtQQ/t+SPnz1WSLGmPoHG0rJg9gpNFjHyk32/b32v/f27bcjcBmXjLM7hZZTVrCRVpExB/G3cN2pmTIEzP53Hxu1z7LTQkPjlHOsswTy8FJKET2nF6cwu0g7lZXThH/awHXHe8GOAXWbSDv5+VEuViWeTFliwCQAaguFTI3a1hqiYb5LqvhXhvytZ5k3VzNMldr0Und1kfLby+3uSkAMrRe9fPFzOq/GHjPY6NIHE1JoF57UXeRDpzGT6MiNB/m02PsxwQVcMItsOH6iMI0knlft32kTqaKkv0uw1NJxgU5o1k6w+JDFyKrB0iymHLG4/3ByeMd3/qRyy4yQV+k6yMrORW/Xn5/jmyvaO43ddMVNQSe/2FYDiEl072SVGuIm7BJ8c9aFnIWw8WnkA
X-RazorGate-Vade-Verdict: clean 0
X-RazorGate-Vade-Classification: clean
Received: from [192.168.2.49] (70.52.161.120) by cmx-torrgo002.bell.net (authenticated as dave.anglin@bell.net)
        id 6ADEE81F03AAF213; Sun, 29 Nov 2026 22:36:57 -0500
Content-Type: multipart/mixed; boundary="------------PK21s11YkZ78n53S9PVh60KL"
Message-ID: <089383d0-c045-49e6-a880-7f7af15b9cd7@bell.net>
Date: Sun, 29 Nov 2026 22:36:57 -0500
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [SPAM] [PATCH] parisc: Mark cr16 clocksource unstable on SMP
 again
From: John David Anglin <dave.anglin@bell.net>
To: linux-parisc@vger.kernel.org
Cc: Matt Turner <mattst88@gmail.com>, Helge Deller <deller@gmx.de>
References: <20261126-parisc-cr16-smp-v1-1-fb8e1f730eca@gmail.com>
 <a57a5e11-8783-4c48-8473-1ad93063c6f8@bell.net>
 <352933bd-45f2-4201-8643-dab000f70e66@bell.net>
Content-Language: en-US
Autocrypt: addr=dave.anglin@bell.net; keydata=
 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
 T70V9SSrl2hiw38vRzsl
In-Reply-To: <352933bd-45f2-4201-8643-dab000f70e66@bell.net>

This is a multi-part message in MIME format.
--------------PK21s11YkZ78n53S9PVh60KL
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

One more data point on this rp3440 (4-core 800 MHz PA-8800): I measured the actual cross-CPU cr16
offset by pinning a loop across CPU 0 -> CPU N -> CPU 0 and taking the minimum round-trip sample:
CPU 1 vs CPU 0: offset = +799 ticks (+998.8 ns), min RTT = 150558 ticks (188.2 us)
CPU 2 vs CPU 0: offset = -1055 ticks (-1318.8 ns), min RTT = 139018 ticks (173.8 us)
CPU 3 vs CPU 0: offset = -497 ticks (-621.2 ns), min RTT = 150542 ticks (188.2 us)

So on this SMP system, the cr16 counters across all four cores are aligned within ~1.3 microseconds
(down in the cross-core migration asymmetry noise), and the oscillator drift is only -4.626 ppm.
Downgrading cr16 to rating = 0 and CLOCK_SOURCE_UNSTABLE on SMP systems without a secondary 64-bit
platform counter throws away a 1.25 ns resolution clocksource that is synchronized to ~1 us across
cores, forcing a fallback to jiffies and breaking ntpd (which also keeps the PDC TOD clock updated
via 11-minute sync).

Thus, if you don't have a local high-resolution clock source, it's pretty much a requirement to run
ntp or chrony to maintain clock synchronization.

Dave

On 2026-11-29 9:17 p.m., John David Anglin wrote:
> Hi,
> Following up on my previous message: on my rp3440 (SMP), cr16 is the only hardware
> clocksource available (there is no 64-bit platform counter):
> $ cat /sys/devices/system/clocksource/clocksource0/available_clocksource
> cr16
> 
> Marking clocksource_cr16 with CLOCK_SOURCE_UNSTABLE and rating = 0 on SMP forces
> the kernel to fall back to jiffies, which is too coarse for ntpd to discipline the
> clock (producing the ~320-750 ms offsets and ~400 ms jitter above).  After reverting
> this patch so cr16 remains the active clocksource, ntpd syncs cleanly with
> sub-millisecond offset and jitter:
> 
> dave@mx3210:~/gnu/gcc/gcc$ ntpq
> ntpq> peers
>      remote           refid      st t when poll reach   delay   offset   jitter
> ===============================================================================
> +time13.nrc.ca   132.246.11.233   2 u   45   64  377  18.1744   0.1666   0.3055
> -s-216-232-132-1 216.232.132.102  2 u   52   64  377  59.3704   1.3913   0.3310
> *ntp1.yul.canix. .PTP.            1 u   52   64  377   5.2611  -0.2417   0.3823
> -s-216-232-132-1 .PPS.            1 u   52   64  377  59.9847   1.4720   0.8548
> +mctnnbsa45w-142 .PPS.            1 u   50   64  377  23.3632  -0.5432   0.6421
> 
> Perhaps cr16 should only be marked unstable/downgraded on SMP if another higher-resolution
> clocksource is actually registered, rather than falling back to jiffies.
> 
> Dave
> 
> On 2026-11-29 8:44 p.m., John David Anglin wrote:
>> Hi,
>>
>> Did you check whether ntp syncs with this change?
>>
>> dave@mx3210:~/gnu/gcc/gcc$ ntpq
>> ntpq> peers
>>      remote           refid      st t when poll reach   delay   offset   jitter
>> ===============================================================================
>>  time.nrc.ca     132.246.11.233   2 u   10   64    1  16.9890 322.8841 415.8595
>>  time.cloudflare 10.70.8.36       3 u   10   64    1   3.9136 323.0037 422.1554
>>  time.cloudflare 10.70.8.36       3 u    9   64    1   3.9537 750.5569 411.6891
>>  ntp2.torix.ca   .PTP0.           1 u    8   64    1  23.8445 748.7844 294.9728
>>  zero.gotroot.ca 38.39.162.140    2 u    7   64    1  58.8008 758.6313 266.1229
>> ntpq> quit
>>
>> Dave
>>
>> On 2026-11-26 9:38 p.m., Matt Turner wrote:
>>> Commit 340233dcc016 ("parisc: Mark cr16 clock unstable on all SMP
>>> machines") stopped the kernel from using cr16 as its clocksource on SMP,
>>> because the cr16 interval timers of different CPUs are not synchronized.
>>> Commit b5ff52be8913 ("parisc: Convert to generic clockevents") moved the
>>> clocksource registration into time_init() and dropped that check, so
>>> SMP machines use cr16 for timekeeping again.
>>>
>>> On a C8000 with two PA-8900s, the cr16 timers of all four CPUs differ,
>>> by 0.5 seconds between the cores of one processor and by almost 3
>>> seconds across processors. With cr16 as the clocksource, time jumps
>>> backwards whenever a task moves to another CPU, and systemd-journald
>>> keeps rotating its journal with "Time jumped backwards".
>>>
>>> Register the clocksource from a device_initcall() again, once the
>>> secondary CPUs are online, and mark it unstable on SMP as before.
>>>
>>> Fixes: b5ff52be8913 ("parisc: Convert to generic clockevents")
>>> Cc: stable@vger.kernel.org # v6.12+
>>> Signed-off-by: Matt Turner <mattst88@gmail.com>
>>> ---
>>>  arch/parisc/kernel/time.c | 22 +++++++++++++++++++---
>>>  1 file changed, 19 insertions(+), 3 deletions(-)
>>>
>>> diff --git a/arch/parisc/kernel/time.c b/arch/parisc/kernel/time.c
>>> index 71c9d5426995..c14fb9002cdd 100644
>>> --- a/arch/parisc/kernel/time.c
>>> +++ b/arch/parisc/kernel/time.c
>>> @@ -229,7 +229,23 @@ void __init time_init(void)
>>>  
>>>  	/* check for free-running 64-bit platform counter */
>>>  	parisc_find_64bit_counter();
>>> -
>>> -	/* register at clocksource framework */
>>> -	clocksource_register_hz(&clocksource_cr16, cr16_clock_freq);
>>>  }
>>> +
>>> +/*
>>> + * Registered once the secondary CPUs are up: time_init() runs before that,
>>> + * when num_online_cpus() is still 1.
>>> + */
>>> +static int __init init_cr16_clocksource(void)
>>> +{
>>> +	/* The cr16 interval timers are not synchronized across CPUs. */
>>> +	if (num_online_cpus() > 1 && !running_on_qemu) {
>>> +		clocksource_cr16.name = "cr16_unstable";
>>> +		clocksource_cr16.flags = CLOCK_SOURCE_UNSTABLE;
>>> +		clocksource_cr16.rating = 0;
>>> +	}
>>> +
>>> +	clocksource_register_hz(&clocksource_cr16, cr16_clock_freq);
>>> +
>>> +	return 0;
>>> +}
>>> +device_initcall(init_cr16_clocksource);
>>>
>>> ---
>>> base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
>>> change-id: 20261126-parisc-cr16-smp-c6327c4c178e
>>>
>>> Best regards,
>>> --  
>>> Matt Turner <mattst88@gmail.com>
>>
>>
> 
> 


-- 
John David Anglin  dave.anglin@bell.net
--------------PK21s11YkZ78n53S9PVh60KL
Content-Type: text/plain; charset=UTF-8; name="cr16-off.c"
Content-Disposition: attachment; filename="cr16-off.c"
Content-Transfer-Encoding: base64

I2RlZmluZSBfR05VX1NPVVJDRQojaW5jbHVkZSA8c2NoZWQuaD4KI2luY2x1ZGUgPHN0ZGlu
dC5oPgojaW5jbHVkZSA8c3RkaW8uaD4KI2luY2x1ZGUgPHVuaXN0ZC5oPgoKc3RhdGljIGlu
bGluZSB1aW50MzJfdCByZWFkX2NyMTYodm9pZCkKewogICAgdWludDMyX3QgdjsKICAgIGFz
bSB2b2xhdGlsZSgibWZjdGwgJSVjcjE2LCAlMCIgOiAiPXIiKHYpKTsKICAgIHJldHVybiB2
Owp9CgpzdGF0aWMgaW5saW5lIHZvaWQgcGluX2NwdShpbnQgY3B1KQp7CiAgICBjcHVfc2V0
X3Qgc2V0OwogICAgQ1BVX1pFUk8oJnNldCk7CiAgICBDUFVfU0VUKGNwdSwgJnNldCk7CiAg
ICBzY2hlZF9zZXRhZmZpbml0eSgwLCBzaXplb2Yoc2V0KSwgJnNldCk7Cn0KCmludCBtYWlu
KHZvaWQpCnsKICAgIGxvbmcgbmNwdXMgPSBzeXNjb25mKF9TQ19OUFJPQ0VTU09SU19PTkxO
KTsKICAgIGNvbnN0IGRvdWJsZSBuc19wZXJfdGljayA9IDEuMjU7IC8qIDgwMCBNSHogKi8K
CiAgICBmb3IgKGludCBjcHUgPSAxOyBjcHUgPCBuY3B1czsgY3B1KyspIHsKICAgICAgICBp
bnQ2NF90IGJlc3RfcnR0ID0gSU5UNjRfTUFYOwogICAgICAgIGludDY0X3QgYmVzdF9vZmZz
ZXQgPSAwOwoKICAgICAgICAvKiBXYXJtIHVwIGFuZCB0YWtlIDIwIHNhbXBsZXMsIGtlZXBp
bmcgdGhlIGxvd2VzdCByb3VuZC10cmlwIGxhdGVuY3kgKi8KICAgICAgICBmb3IgKGludCBp
dGVyID0gMDsgaXRlciA8IDIwOyBpdGVyKyspIHsKICAgICAgICAgICAgcGluX2NwdSgwKTsK
ICAgICAgICAgICAgdWludDMyX3QgdDAgPSByZWFkX2NyMTYoKTsKCiAgICAgICAgICAgIHBp
bl9jcHUoY3B1KTsKICAgICAgICAgICAgdWludDMyX3QgdF9yZW1vdGUgPSByZWFkX2NyMTYo
KTsKCiAgICAgICAgICAgIHBpbl9jcHUoMCk7CiAgICAgICAgICAgIHVpbnQzMl90IHQxID0g
cmVhZF9jcjE2KCk7CgogICAgICAgICAgICBpbnQ2NF90IHJ0dCA9IChpbnQzMl90KSh0MSAt
IHQwKTsKICAgICAgICAgICAgaWYgKHJ0dCA+IDAgJiYgcnR0IDwgYmVzdF9ydHQpIHsKICAg
ICAgICAgICAgICAgIGJlc3RfcnR0ID0gcnR0OwogICAgICAgICAgICAgICAgaW50NjRfdCBt
aWRwb2ludCA9IChpbnQ2NF90KXQwICsgcnR0IC8gMjsKICAgICAgICAgICAgICAgIGJlc3Rf
b2Zmc2V0ID0gKGludDMyX3QpKCh1aW50MzJfdCl0X3JlbW90ZSAtICh1aW50MzJfdCltaWRw
b2ludCk7CiAgICAgICAgICAgIH0KICAgICAgICB9CgogICAgICAgIHByaW50ZigiQ1BVICVk
IHZzIENQVSAwOiBvZmZzZXQgPSAlK2xsZCB0aWNrcyAoJSsuMWYgbnMpLCBtaW4gUlRUID0g
JWxsZCB0aWNrcyAoJS4xZiB1cylcbiIsCiAgICAgICAgICAgICAgIGNwdSwKICAgICAgICAg
ICAgICAgKGxvbmcgbG9uZyliZXN0X29mZnNldCwgYmVzdF9vZmZzZXQgKiBuc19wZXJfdGlj
aywKICAgICAgICAgICAgICAgKGxvbmcgbG9uZyliZXN0X3J0dCwgKGJlc3RfcnR0ICogbnNf
cGVyX3RpY2spIC8gMTAwMC4wKTsKICAgIH0KICAgIHJldHVybiAwOwp9Cgo=

--------------PK21s11YkZ78n53S9PVh60KL--
