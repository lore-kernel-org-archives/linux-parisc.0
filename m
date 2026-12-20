Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.105
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797732127;
	b=D/QG/oOE2tEqHDo9QjbKcqhzAsYW8p8OIBVJ+NddrxQxL/zMWzGwBV1I80nMP2GuT8AO
	 qMotbvxBMd4mGgmkMrOcMA3ehjytiBG5ITsKC0ib3slBb+i+8JTYIXuMccnqc8S3yBqEI
	 eC2YXxFdzLSKI0VUHKFJO239jGyb4ONSk5aaOtZ5kiucYQFwXFXtIhX9WHlRod5pSH3ZP
	 ZSIpC77oc2RrvL/jNnTsJPsWEAp3y46shyPZvjlafjNzlfYUC7qXLD1w0nC1mj1ThC5Lr
	 XQmvHf17e7HskQG2YH+JrqFORLr855IWKYkCc1U9WAvCfvD6J38k4VGzt1wbub2ndTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732127;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cqZ1yEOxNA6rVo7a6a9AfA/ioVOrh+FhRdKZLxlGDm0=;
	b=b/dL1sbSRvO9CLmAGbp+CWyLehYPe3tu9jIbs+iQ5xC8cF68CnqlI7ZBH1lGE963utwM
	 qnHbybVyjeQPAZjrWw6r+kfWnOxQ61HyDitmFjZ2ki1Lo8JuDyEmgYh/tzfocs81vjsi2
	 51Vul8yDiYwwpQ8MTH22fb3fVXSdxGnnS2TBrAKYVLvzU4+iid7BeUqaLvTbyjx4tOaa3
	 pKTpPptnSev93cwRvjh36gfL4AITIHWF0ShrC7IZvSujgSnNYLDQ6Hq2u++aKoI/h2IRn
	 4uOFBEMC8GZHrZQuhskG2Ep4Q+FXL8+WNPr/PXwcw57dAunJEr2hn9nxJ4CW6580SeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=Vnf7DInx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.193.105
Received: from YT6PR01CU002.outbound.protection.outlook.com (mail-canadacentralazon11022105.outbound.protection.outlook.com [40.107.193.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE5D606A32F;
	Sun, 20 Dec 2026 02:02:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE5D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=Vnf7DInx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d7Vc9bVdHzUuSWx+0XOusFkTsDOJXZOSGLj99p3eJIX7972Yb22iw3UV6ofI1zUL6PK7gUez0IY4Yl4vECp87uQK87aumQKQVDGsqStpFTAmAz9/zRikdtU5zwLeD6x+G5mGcIFLvj5fbLZy9zNYIsrvZPEzkldKXmJmjKK3oGNVFrOWaa0SK2yWYq6gVCeF0WT00dM7hg5mlBECDG3DDVBAaYMt1lSF1NcZDsKAMFJ86NmYa/YZW3E9TnqfEWnaxH/cMz3mDO0YNt/fK2jVU+yxwPZ22sSQTI1oH7moh3Z5BtRx953BqWtSxHmKnaDAp6jITF2f5MOMPuX9YwhU0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cqZ1yEOxNA6rVo7a6a9AfA/ioVOrh+FhRdKZLxlGDm0=;
 b=gZQuvVyMHTtazAHWq+v+p81V2u5XDEL8Do8Lc49A6vtFnsdx28DEq32Pqlqb6j8WyUTgEw18zWPfyDPYV1ILi4yjCidXI+fh5Xcl8uWFAf/YqQ9fkq8Vb4zvOa3/LZ9+VbWbiZkpV5M18pLClUPnRGhalbhjkp1CibqCGJO4apNZ4uqvDsNi7HKPjBYd67wTh/c8I4AdwvUgnPSqIabjSbObBlbmH5uU0GD+Kh1pPEKsFvyn6rO4Zf5sc9fkrKwP/vvvlfbuHApfWqY1kD1LD1CVGqdgpyQtotAeWCPDh8+xVVx8lz6eMtVyBoCfEupvTPJEtJRs/jCMOWA8aWbkiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cqZ1yEOxNA6rVo7a6a9AfA/ioVOrh+FhRdKZLxlGDm0=;
 b=Vnf7DInx3v/aBFCJj6O/P4YZxok8XUEvI4p9RcHIWnjaERot15T+E7D85sZwjMWrg/jZTR+grj1jnKMFDdXg1zFjZqyTBMXcRFPqTlMSXgw7ZLlT+Gj0kEQVqZt/55qXLXPGgdorzxJFdccqLQ1jYznd2v5GJo8M+ZZas9MNxUDw7LGkXPdQLOJAWpLPBSF3MuP+EPKVxjmigNkxHrjhUxHm1bCdClHONe2jWaN/Z68IriY3GOqTrl8lWlDuFJczhEqoTyF7+GrAeYUhImORXXgH9iKhbOVrEFO2R3Heq9RzpCRA5/9oHLmARKU+f80tehQRJ1m1KoP5N4Wv8Q0Z0A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT3PR01MB10671.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:f8::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Sun, 20 Dec
 2026 02:02:03 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0731.005; Sun, 20 Dec 2026
 02:02:03 +0000
Message-ID: <d7914d61-a38d-4745-9b52-34369998d109@efficios.com>
Date: Sat, 19 Dec 2026 21:02:01 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/16] parisc: membarrier: Add full memory barrier in
 switch_mm()
To: John David Anglin <dave.anglin@bell.net>, Helge Deller <deller@gmx.de>,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, linux-parisc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261127185822.158216-1-mathieu.desnoyers@efficios.com>
 <20261127185822.158216-10-mathieu.desnoyers@efficios.com>
 <1c275b4d-7a58-4053-939a-e0855c3d46cd@gmx.de>
 <d4291a61-3c8b-4eee-ad56-f206328c1456@bell.net>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <d4291a61-3c8b-4eee-ad56-f206328c1456@bell.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0092.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:84::11) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
X-Mailing-List: linux-parisc@vger.kernel.org
List-Id: <linux-parisc.vger.kernel.org>
List-Post: <mailto:linux-parisc@vger.kernel.org>
List-Help: <mailto:linux-parisc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-parisc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-parisc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-parisc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT3PR01MB10671:EE_
X-MS-Office365-Filtering-Correlation-Id: 63a9cc90-6674-4bae-6401-08df5e3d3da3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|10070799003|1800799024|376014|10067099003|3023799007|6133799003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|56012099006|4143699003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	6zKAxN1SY1g2j74uH0AtwJbTXaUvFe2G529r8rn2F7J5NUfcaF9SDrr637CiiElZ16T5tZSUv199n/Sy0ypiR8+aPG9OKcvxWqX+Xl9DSoGf1GLUGmeyug9U4nsd+bMZOxKE26HQO4wYkc8IE2Qi9k6NKAj+fnFfRPgqMaJlM17aJDDyCwTALY6tv00drdVoenpnPhSh5JS4KSnxh9bl2GYxDl1sU276Ct6bGUhL2u4W1seVbZ95djDdqo7VOv+QORq4J+C6wr1cIos73x4h+iTghz4tN7OXx1lzB28xxpxEhFpp/F11cBKzAmXCjtjdKKjaReX0aMRWZAIzqCx0uwbs8LEw2smaYd0yooJexFeIBMRp1uyhfT7iXqizOvfAbhUOpTAq7uAVVzLqqv/cKxWiCzOBoPI8azBxHp38UoSqtwuqZ9KgeIf9R5mb7h3WQRT9IEBpcU/4NiBOGlynWY5KwQPvK6PbG9ZvbVIdGu5meUnHb3/Z6bjQFK32GdiQV3rL4KbcUU03sT4aaGphrhITveDVt+x6a+T8oiy/BUhg9MEfTyxMPcOR7rha3WhquN/2MOeFvny9oftyrAiTFu7PC3w5CYpgUMBCVqKt7Co=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(10070799003)(1800799024)(376014)(10067099003)(3023799007)(6133799003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(56012099006)(4143699003)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?L213RVg2U25iQ0JLSG1XZ1RhWEtmMnlIeUZCcHJ3aHVNcytaZDlQc2wyY0M2?=
 =?utf-8?B?V2g5UFJ5Vy9vVVZObUFVL2JhYStjZTN1OG8zQlpndXc4NmtWTXFrekZ2SXpB?=
 =?utf-8?B?dkIxYTNCU1dmTU9zQ0FLNmZjbDd0b3VtRFJLM1ZRZFR3OVo2VVhadzB5RmhD?=
 =?utf-8?B?QjI5TnMwUUZxT1ltdTREV0ZmRVhtd0I1ZkdLVXNqWldGQmRYemVjcDdPTkZt?=
 =?utf-8?B?Y3BlTit4TlNEcmZHRmM3aGYyYjVtOXFmOUhhUXl4MVVBTU1nL1I0bHhGNXZU?=
 =?utf-8?B?bDg2SW9GT3hnQzE5TzhpL2hDM0hMZUJRZmpnaHUrSFNNQWRTNUxRZDR0OSs5?=
 =?utf-8?B?ZU9TenA0cUkreFhmU2pkeW1LeFB5UCtrSnoyd0dkTlQ4bGhJL0liMjJ6dmE2?=
 =?utf-8?B?NXdad2tkTmF2OWdGazAraUxWb1I2MkViL09TUWhQeXN0VUg3RFpyVFlaOUhz?=
 =?utf-8?B?MC9TUmc0MnJoblU1b2xJNFJpN3NPRXdWYXNQMi9IbzdLZ093SXplM0FMY3Q1?=
 =?utf-8?B?anljN25sQVRNQk1ZbWkwR1ptaG1GOFA1K1JZU09MZ3M5blh6a3A4Nmd6eXVp?=
 =?utf-8?B?aEdYakU1cngvUkdEbzZxZE1PSlJYVXNOVFVET1RaZVFDeFZtaURxbWpHamRo?=
 =?utf-8?B?OFlNTm1kWTdENjJZRnNzaElyOUNNdXFEdy9kUVBqQm5xQ1RBK2ZEUFFWWnkr?=
 =?utf-8?B?L1JpanViNDFiQzBkVG1VNEJ2Rk1aakpSYytNakZqV1pFcVN5TGc0cll1V1M2?=
 =?utf-8?B?b21ZMUFHUms3TXBHdmdmeE5ZdGErcC9CRXY5czRiQTVyYzQwdUNuQmFSYnhW?=
 =?utf-8?B?enh1MUdBSUg3Q1N6TWNOMm16R3JqNkR2Y2pvekQvSDBxMjJCL0lvSC85Nml0?=
 =?utf-8?B?UWZ2cjI4UnlGb2NTa2FXcFdSTkRVWlp4bkxwSXB2TzRuaHJwbVVNT3JwNThP?=
 =?utf-8?B?cVBCM012a2dVM0czb3IwQWs0bm5rNDZVZFZ4dmpzK1hiN0VmYWFCN0sxaTZo?=
 =?utf-8?B?OUhWY1JNNzRnb2h4RkE2bTFBeGdHRVJXbExoRW9iNk02d3pXYXNOdnFkY2Rl?=
 =?utf-8?B?VkwvTEsycGQyY2VlcVIyV0I1YmwwYmxwMDVIWXBrVXF4Nm1FZzU3bUxROWRQ?=
 =?utf-8?B?emxpRDFqRjZvNFd5ZXducFU3MEFmRzVVaFM2VnJTakIvbVhUOHI5L0JpVGxU?=
 =?utf-8?B?TmxsQ0dRMmlHZUJYbm5wRStlNFNNajEvcmtRRzZpNjExZmp2K24wZGtSS204?=
 =?utf-8?B?NzV3emlUeXpXVlh5L09pWmtmUVk3RDArV0pNV0lNNmVuTlE5Z05VN0tWcFU5?=
 =?utf-8?B?bjg3cEh2a2xYNUQvOTBvNVMrU2tQSzdCdDZWRVFIazc0V1ViK0dxTGhNbllN?=
 =?utf-8?B?WUI0RHZINHBsQmhiQ1M3MEluajRXbTBKNmQwd2xGWEtrY2NmMHA4MTRvcG9Q?=
 =?utf-8?B?WnlRQllrSXp4b2J2bjI5YXhPU2NEUk9qNk9mZUcvSkROUytuQVV2cWlsNC9w?=
 =?utf-8?B?OFBXUDhQZ051aVpydlIwbWtDd2ZvR1FKK1hHT0RrL1dEUlc4UXF5dDhiRjhP?=
 =?utf-8?B?VmhIWU9hMVcyaHFyNFpuMUl2Y09PQWYyQjVxeWVHRHRoN3phbGhKay9hNjdr?=
 =?utf-8?B?UXE4Nm9kMEZwOXNCaUJ5L0VBNXNYdlgwUVNZNEp2bjRWZEQ2bzZSc1h2VDJx?=
 =?utf-8?B?NjFKT1hDV05NYVB3ajY5ODJhM2lqZ1lPOFNpN3pTRFkzZkZCOW1SalZHU3ow?=
 =?utf-8?B?OVZzMnJTbXJyekE3bWtNVlVSL0twNVdRL2lpTmVLV2tqK3ZaRE1HR0NpMmpS?=
 =?utf-8?B?Vk1FZW9pb2s3d21uZ3IyVmcwUVZndHBuekpzUXkvYmwvYVJFcmtDQ29BK3hR?=
 =?utf-8?B?YUtCZHNCR1VPWjV0S0FSU0NJSVdtYnNPOC84T0V5a0Z5MTJLNGdUcWNNWWlE?=
 =?utf-8?B?YTZUUHJaRDJIRkp6NkFGZHpQaHBkOHgyZlJ0bWcwbXdhVlBJK29kK210RStE?=
 =?utf-8?B?YXpsOHVZRjFQT1U4cWpvcWJIWGl1aUZVQnBjNUFiWHRET2JGaWN2ZStiOUhm?=
 =?utf-8?B?S0NtQTk0N2llNVE4M21CWURNNFJRU2FpenYrSnAybTFkc3dZcElnZTQzZmNO?=
 =?utf-8?B?OEVYaUgxYjk2Yk1VM3A2ZXhwV1I1b2xrS3pZYTVUUElaU0N1bFFUSWFyelds?=
 =?utf-8?B?MVJTUVBRcEZDL1lGdTc1U3dDK2FJc0Y4aGc2YW92WEtPZU5kenRESm91S0cx?=
 =?utf-8?B?Yk1zQ0pyME5OQktCc2NzdndQQVlmaDBaejJHRkI1N0pGdGZEdE5SbFFpaktn?=
 =?utf-8?B?OW9EdmhPRW9nNGFqRXpwcE90M3FFQS9IbGk2VUpsRms4M0N1TzNndHhodm5h?=
 =?utf-8?Q?05IjizznavMTrdBbF0sjIhrT9HqNPJLv1ZB6HokMCF6p5?=
X-MS-Exchange-AntiSpam-MessageData-1: ihcBfTi1DGvdutbNSSGY4LhRiVPdS+FaGdo=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 63a9cc90-6674-4bae-6401-08df5e3d3da3
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 02:02:03.1168
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PYIGd+xSf+gtcghe1dE7CUc78RTFU/8mNu1NMX8dylH8fcE9QLg4hlv/3PtQ6XgPeMdWxUxSpyYra58HnsMuVwsZfnXujDpnrQ/7f5iDnAo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT3PR01MB10671

Hi Helge, hi Dave,

On 2026-12-18, Helge Deller wrote:
> atomic_read() on parisc uses a spinlock, implemented with ldcw (which syncs caches)
> and stopping interrupts.
> smp_mb() is just using one asm statement: "sync", to sync caches.
>
> Thus, I would *assume* the atomic_read() is more heavy-weight than smp_mb()
> and that dropping atomic_read() and just staying with smp_mb()
> would be better.

On parisc, atomic_read() takes no lock. It is a plain load:

  static __inline__ int arch_atomic_read(const atomic_t *v)
  {
  	return READ_ONCE((v)->counter);
  }

(arch/parisc/include/asm/atomic.h). The comment above it says that
reads need no lock, because aligned word accesses are atomic. Only
atomic_set() and the read-modify-write operations take the hashed
spinlock.

So the check costs one plain load from the next mm_struct. When the
next process is not registered for an expedited membarrier command,
the switch skips the SYNC. powerpc and riscv do the same atomic_read()
of membarrier_state in their membarrier_arch_switch_mm(). No change
planned, but see the SYNC question at the end.

On 2026-12-19, John David Anglin wrote:
> Both ldcw and sync are full memory barriers for loads and stores.  The sync insn is
> more "heavy-weight" in that it also ensures ordering of cache flush and purge operations.
> Ordered stores have release semantics, so it's possible for a following unordered load
> or store to execute before the release store in a spinlock.  See table on page G-5 of
> architecture manual.   One would need a ldcw or sync (smp_mb) in the release to ensure
> that the instructions in the spinlock are executed before any following load or store.
> This is PA 2.0 specific.  Loads and stores are strongly ordered in PA 1.x.

Thank you for checking this. You describe the case which the patch
fixes. membarrier needs the store to rq->curr ordered before the
user-space accesses which follow. On this path, the only ordered
accesses which always follow it are release stores. So a plain
user-space load can be performed before the store to rq->curr.

Planned fix for the next round: the changelog will cite the table on
page G-5 of the manual.

A related question. Page G-3 of the manual says:

  In multiprocessor systems, to allow non-privileged code to do cache
  management, system software must execute a SYNC instruction when
  switching processes.

I could not find this SYNC on the context switch path. _switch_to in
arch/parisc/kernel/entry.S only saves and restores registers. Without
this patch, switch_mm_irqs_off() and smp_store_release() issue no SYNC
either.

Is this SYNC missing in Linux? A SYNC on every context switch would
also give membarrier its barrier, and this patch would not be needed.
This is close to Helge's proposal. Its cost is a SYNC on every switch.

If you prefer to keep this patch, would one of you be able to give it
a Reviewed-by or an Acked-by? It is compile-tested only.

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
