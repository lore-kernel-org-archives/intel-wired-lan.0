Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6695606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 11:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=D3t42aQH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fr+86302
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8E42140C2F;
	Thu, 10 Dec 2026 11:20:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hy0Fw5HCkane; Thu, 10 Dec 2026 11:20:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7C82140C2B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901655;
	b=ckgHAKaQ6buMyoETHJBsRAPvMZbSkKBnnW4bUarKJY5kk3pqUWRimOMOn2ZBzzqw3iTn
	 +jSwxemRiDDFZMJe8e3vp+ZbVmxZ9bis/LomIeyx4f0gUi6HjRzZyv9jAi9/g+qi00cYM
	 u2LX0zelI0D8wlt9tlUWiAy5w9MGBoNsslTrrkTD9BFu5045+KW2A3+CZGPB7H7iVRrVN
	 u7Rc5hwQnuu/GgDXosUuxwQf5KmKcPRxED8dtz+X2hdrF8OnPn3OwSPP9zl4qc/9mWFf/
	 8D4kcMdoiQQFJej8HYMAFO/9T8iAiaN6kEMC2/XFS06+/lsHeExfyHzOowQprEiu9Og==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901655;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:To:CC:
	 Subject:Thread-Topic:Thread-Index:
	 X-MS-Exchange-MessageSentRepresentingType:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-Exchange-Organization-SCL:X-MS-TNEF-Correlator:
	 X-MS-Exchange-Organization-RecordReviewCfmType:x-ms-reactions:
	 Content-Type:MIME-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CcUUh5edg8QxAMSU5mnBJ+jH15HoijxA+dmyMx6SGA0=;
	b=rQquLq08n2soQaN7CCgBfgH7Nn1lvfpIj68k4nYSndGPDnogqCsU9VuH0SUe4suBpXwM
	 FqzCGTdYXZapZh8k+JMqdmNXrMocY/9czgYYKHuKLAUHlQ8MPigDg4YLEn+HupIIpD8Rp
	 MtOPWnRnGadLaFmLdXsbFDHNbu6U6b7nxSwPDguWNjJhrjxwTscmk5mdM3EzzbEvrP/5M
	 EPNRrpCYXtVANHyXgs/Z5FDS1f9cpMlVucPtlW3ZcqoWZdaPW3WpiRwcLh6chTJGaPag6
	 clo1FxhWHfF/6wxmm5ajI3qEDTl2oA1I44gM7yxDIwkOAxPBgoDsRQgfrY1wKTyVdGg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796901655;
	bh=CcUUh5edg8QxAMSU5mnBJ+jH15HoijxA+dmyMx6SGA0=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=D3t42aQHC+7KU5ugUONBc1nKe/dfWvxqdnWOb23d6lETrHzmHK6MQuKt3Mn9vj6Ij
	 TbARVPLo9sKl7mhM3qOWsB0LVFuojEJHiWF6owxk+qO90Wwaq72VF550wov2EiY5oc
	 5B8iUxQQjtHqGcn0yz/0TDWK98p1SY3t/IYOYxhTrRfqsqxXA/DZ9hYsDaEBggabYx
	 RsY/K1lX71o7FHp13kTEzi0Bh1uoMNNFTk5HkDs3uezIjPzfGpbIGsQXmfi4unecNJ
	 4KhnYvVT7PIgiQFZIjpJV3BRCONrES2tHOQJlVhEc7cRRuL2UVqWfaZ8IDp22LXL8W
	 R3+S9WDj1xJmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7C82140C2B;
	Thu, 10 Dec 2026 11:20:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B8624372
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:20:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AA029405D0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:20:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HjmqWR19a4Ap for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 11:20:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CC8EE40071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1135"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1135; helo=mail-yw1-x1135.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Fr+86302
Received: from mail-yw1-x1135.google.com (mail-yw1-x1135.google.com
 [IPv6:2607:f8b0:4864:20::1135])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CC8EE40071
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:20:49 +0000 (UTC)
Received: by mail-yw1-x1135.google.com with SMTP id
 00721157ae682-8b5e346b658so21326737b3.3
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 03:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796901648; x=1797506448; darn=lists.osuosl.org;
 h=mime-version:content-type:content-language:accept-language
 :in-reply-to:references:message-id:date:thread-index:thread-topic
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=CcUUh5edg8QxAMSU5mnBJ+jH15HoijxA+dmyMx6SGA0=;
 b=Fr+86302N2khZGnntHQvuKEKiEv+tHFI+OZ9VoV+U8HCNvZ+zshrJ9NNtqo7xzYYR7
 LZ3jX0zn+GfKlGoi9PeLx/UF5L5p2sK3GQTzuOccHbbt6Ig6o7tbUte9uJw8lb9tiS4C
 PNewlkE9mo5I/8n/8rPHxlRBiULXxVl69Fjbxi7v4aBxPEjVboEVV7bZvbynvzBYBEf0
 cE55y8jCZpQti6W1itfIFxzRPA1mCyeRM3R2idcx/Tl1Lb4G2qlnfO77MiLZKYYYw7Kr
 qis2k262bmO7QMGrSKKZYKttO3Qs4bPEi4rA6YZJ41Fky6FZ835gFU7w6V4+9ezkkBNZ
 Joag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796901648; x=1797506448;
 h=mime-version:content-type:content-language:accept-language
 :in-reply-to:references:message-id:date:thread-index:thread-topic
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CcUUh5edg8QxAMSU5mnBJ+jH15HoijxA+dmyMx6SGA0=;
 b=EnOvNcZlQf+RkeWsMtQnnFOaR2xSrdhIv/hz8gR3Hh8pplSq9cXtSGFuaA2xNYRht1
 WMh5yg9paeQPC8J8+IhQDrw3xKB3afnFS1VHI3ydzVFxnsibajHI+Ig2ucTw4gPC+JYF
 /mffu0PnYJHzMP1LPQUDoH+A4kSVZ2YJZFljRHkBs7BTFKesAzPa9zVkec/+yVu9SPec
 HJqmSMNNWM56BOhxWeDUMmqu/TaRh5yfSyOeAthQvueZws2VCa/zM0cYWZk5kEO3LFBb
 qBf35wJxk55zZh0hNjSHum3Dfws344b42GdJ2Ig0bs+o6XipYAsYo+1UmkPmqEbvVb8v
 d2eQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHGEOVqdWeiggwmLlASCNH5plJ2xcScgifEKcGV+ZzCIC5C1seOMb6U5EtZaxCkkLAqfNSQjFMsO1bcnv2V6ss=@lists.osuosl.org
X-Gm-Message-State: APuU4Z/PjldRfX56tMP2XovTpcld/7Z4hjE4zEVWp6bZR1doYrGgGQh5
 kbQ0fz9PiGpkQSlm5xjPuP0HC5690qr6qz7dXNYOt/oHXKg/QU1WmPK6
X-Gm-Gg: AZFdTZfOFA/iiHZ4SSNmg0+NnecTz0QbU2j09/xz+z2IR+bB2I5/fiI4t3VXOlORsP2
 P0E6vkUxINmn/nZgXFbScMKkslzOMnudCr4aP+DFY3Bf722JF73v2xgIL/woDjOnpZFwvfltJsz
 9n9ikzuuCyeCYzkMMGBmlSFpgyfHiatrskPOJFXewb3uxE+9ACh6N9HXrN6+GmHO0gc3pdJzTbc
 C7vNMS2gu0XOMor4QeosW98vcZh/NkHEXy539t3gOV5Ji1GqhUrVtS+iEh2CRcDCWaRIkrNSyvi
 x/jq7FFl35pDkQ6BMlucn9Ae4MFzHwDYi9bc7quaxLaViwjjXpEMkVaxo/F2kkINDBFq9y7I6Sp
 N2uLb3bb/+d8NeMOwi9xaWRNtheRYESZcnW+qJ6nLHADbToepYuAlzoaS3bbhCDMWk2QxRCJqUO
 TcEZfKmOB15M5MJ8NHQI+3g+dtoplSktIR1I/8fPSW1m4WlzOE9QfIN1YwEi3iavJ/c/OGSPuOl
 XliRNE5NcdOXfoMgJhyb448KswEvyKTcS6oOafI40Q3atDGzM8cVQksrMRkbAJB/OesrKhXvdOZ
 oKpF1Jj/pY2FOHMXHbbsEnwPDGJTio8JV8N67lnL0OSe+mYLu7zGc7utXY7p/VRG0hmSSo3ADhj
 wjHmNlFbxpBxoOEWyzEi65LD0sUWaMve2eIm1rFxs5ojXjynqWoU=
X-Received: by 2002:a05:690c:c6cb:b0:8b5:6339:20d9 with SMTP id
 00721157ae682-8b735a964d8mr18056717b3.40.1796901648076; 
 Thu, 10 Dec 2026 03:20:48 -0800 (PST)
Received: from TYZPR06MB7654.apcprd06.prod.outlook.com
 ([2603:1046:c09:1b05::5]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b736675752sm22961777b3.16.2026.12.10.03.20.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:20:47 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 10 Dec 2026 03:10:03 -0800
From: Alex Guo <alexguo1023@gmail.com>
To: "anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>,
 "przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>,
 "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
 <davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
 "kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>
CC: "mateusz.palczewski@intel.com" <mateusz.palczewski@intel.com>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH iwl-net] i40e: use 5000baseT in the 5G entry of
 i40e_speed_lut
Thread-Topic: [PATCH iwl-net] i40e: use 5000baseT in the 5G entry of
 i40e_speed_lut
Thread-Index: ATU4NzUx4UlGIqdHbsb2hFQaXtmItzQ4NDcyzv799YA=
X-MS-Exchange-MessageSentRepresentingType: 1
Date: Thu, 10 Dec 2026 11:20:42 +0000
Message-ID: <CAAi4Z-fit=0GFbPMEmtQn=6eu1Eqqy=Qt1PJURuAGPZrjtyvhA@mail.gmail.com>
References: <179682560275.3307.11856473352484139374@kernel.org>
In-Reply-To: <179682560275.3307.11856473352484139374@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-Exchange-Organization-SCL: -1
X-MS-TNEF-Correlator: 
X-MS-Exchange-Organization-RecordReviewCfmType: 0
x-ms-reactions: allow
Content-Type: multipart/alternative;
 boundary="_000_CAAi4Zfit0GFbPMEmtQn6eu1EqqyQt1PJURuAGPZrjtyvhAmailgmai_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-0.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_CAAi4Zfit0GFbPMEmtQn6eu1EqqyQt1PJURuAGPZrjtyvhAmailgmai_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi,

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
from existing bug fixes and looks for other code with a similar bug
pattern. The report was then confirmed by manually checking the code:
the SPEED_5000 row of i40e_speed_lut in i40e_speed_to_link_speed()
tests the 2500baseT_Full bit, while the rest of i40e_ethtool.c uses
5000baseT_Full for the 5G link modes.

- Whether it was triggered: no, it has not been reproduced at runtime.
The report is based on code inspection only.

- Testing: compile-tested only. It was not tested on real hardware.

Thanks,
Alex

On Wed, Dec 09, 2026 10:13 PM, netdev-bot+sinfo@kernel.org wrote:
Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
--
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

--_000_CAAi4Zfit0GFbPMEmtQn6eu1EqqyQt1PJURuAGPZrjtyvhAmailgmai_
Content-Type: text/html; charset="us-ascii"
Content-ID: <5FC7BAE95127084B97C244F7876DAE14@1>
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
</head>
<body>
<div dir=3D"auto">Hi,<br>
<br>
Some missing information for reviewers:<br>
<br>
- How it was found: by an LLM-based static analysis tool that starts<br>
from existing bug fixes and looks for other code with a similar bug<br>
pattern. The report was then confirmed by manually checking the code:<br>
the SPEED_5000 row of i40e_speed_lut in i40e_speed_to_link_speed()<br>
tests the 2500baseT_Full bit, while the rest of i40e_ethtool.c uses<br>
5000baseT_Full for the 5G link modes.<br>
<br>
- Whether it was triggered: no, it has not been reproduced at runtime.<br>
The report is based on code inspection only.<br>
<br>
- Testing: compile-tested only. It was not tested on real hardware.<br>
<br>
Thanks,<br>
Alex</div>
<br>
<div class=3D"gmail_extra">On Wed, Dec 09, 2026 10:13 PM, netdev-bot+sinfo@=
kernel.org wrote:</div>
<blockquote style=3D"margin: 0px 0px 0px 0.8ex; padding-left: 1ex; border-l=
eft: 1px solid rgb(204, 204, 204);">
<div class=3D"gmail_quote">Hi!<br>
<br>
This is an automated message. This series looks like a fix, but its<br>
commit messages seem to be missing some information:<br>
<br>
&nbsp;- How the issue was discovered, e.g. hit in production, hit during<br=
>
&nbsp; &nbsp;development, syzbot report, manual code inspection, LLM or sta=
tic<br>
&nbsp; &nbsp;analysis tool scan.<br>
<br>
&nbsp;- What hardware the change was tested on. For driver fixes please<br>
&nbsp; &nbsp;mention the device (and if relevant firmware version) used for=
<br>
&nbsp; &nbsp;testing, or say that the change was not tested on real hardwar=
e.<br>
<br>
Please do not repost the series just to address the above. Instead,<br>
reply to this email with the missing information, so that reviewers<br>
can take it into account.<br>
<br>
*IMPORTANT*: If you do repost (for other reasons) - please include<br>
the relevant info in the cover letter or commit messages.<br>
--<br>
The evaluation is done by an LLM so it may be wrong, if you think<br>
that is the case please reply and explain.<br>
</div>
</blockquote>
</body>
</html>

--_000_CAAi4Zfit0GFbPMEmtQn6eu1EqqyQt1PJURuAGPZrjtyvhAmailgmai_--
