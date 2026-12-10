Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C91606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 11:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=6KK/PF3W;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V08iUGhC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1145B81F67;
	Thu, 10 Dec 2026 11:21:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5hSYvqnv8Taw; Thu, 10 Dec 2026 11:21:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 534CF81F84
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796901677;
	b=Fhdfl6JBVSPikRq3EfOkM8YpLzzWHcPpfp4ej6az9OAhr9iIXnNGZjdIB3qIf2dJYw5x
	 wNFIrYSDnRpANvkWcgkw6Iz8LxLNZOX+diD+OeX3Q4BjQjJHEx/q22LwZVubhaWRRvuK2
	 46YBG7VprcIfCG5ttGbTcOLfl1t+1Zby72iUrGvTMXV3NY2eYy+9zTxf/JjZAE4aM+F5J
	 cHMW5c8wisozfnqMtjKQO/5AJBHRya0P5eeFXXXTUU44dLmnsNP/L3uGzbKOVAQcQHT3J
	 ZmCw1QcR1qZAZLGD5TTiUB97pI/72CZ+xzvCNrtMMtKTQy+rjLYYXZXH1agqK/KrDlQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796901677;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:X-MS-Exchange-MessageSentRepresentingType:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-Exchange-Organization-SCL:X-MS-TNEF-Correlator:
	 X-MS-Exchange-Organization-RecordReviewCfmType:x-ms-reactions:
	 Content-Type:MIME-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lfljOX0UEs3/sSpJkjxdRIivfyTYif+W51y7n1ohrN0=;
	b=i4Jfp/zdX5SsOuP2qtNdAx4O9fVuFO+BRoEBUJnoMKvd3J155u3CE/9FDxIga08iMCVl
	 TIU1tBZKzSYSAjH/uXVdCcKYM+zkgbIp+9PgVBpzl/YNU5Mb+HsJ3sFsTRoriWW08VEDO
	 3coOlX/0R2Xi88atRTgX1ba0JvubX249+/SoZsQa1iBDm26YHHNhqNQRSNCULOrM1NJal
	 Ox3FSdmggXHpeIur1bBcpAImvBDmIt3Aa4iaa2Bfs/kJ8E6akU5sGnHkT5fIp8DD8HynN
	 B9k4sc4KdyxGFI9FxX4bVuWZz12t4jIGF/sGJiYd+Ak65RBjHM75T2UxVJ9AJ6J4YWQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796901677;
	bh=lfljOX0UEs3/sSpJkjxdRIivfyTYif+W51y7n1ohrN0=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=6KK/PF3W5H6eXOf6p3Jw/MEPyYoTweqjHxfxJF/VFMeFKNVmxDAbWWwCajSNYX0hp
	 AmI5rHmYw6r5oGQVJav+f82otJl7j8oFofPJAKWktDkVcIIpd9wxjjzXZdFrYdsx6s
	 94O+FquYvghCNIPb/6uFwmR2P4MU6CgyPT9QA/xEnV6Fw6ruSqkHX1L34YKPKz0bVg
	 DJU3JG31JoWflLY3LM0dlBYA44YhkbjjqiQLiQAgiYdxRCfHIKDeFc90/TsyGBoYpo
	 6GzIX8NVE9TJO6nJ/gZuwJcgvRyEzdze6UZufqpttz4iKuAQ0+DfBzFi6w1mJp4CQa
	 wzXk3SVHzlBvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 534CF81F84;
	Thu, 10 Dec 2026 11:21:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 7D3382FF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:21:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A4AD0608AE
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:20:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1vdJK94rZw8M for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 11:20:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B83F16085E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1136"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1136; helo=mail-yw1-x1136.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=V08iUGhC
Received: from mail-yw1-x1136.google.com (mail-yw1-x1136.google.com
 [IPv6:2607:f8b0:4864:20::1136])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B83F16085E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 11:20:39 +0000 (UTC)
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b4d86f5328so17535107b3.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 03:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796901638; x=1797506438; darn=lists.osuosl.org;
 h=mime-version:content-type:content-language:accept-language
 :in-reply-to:references:message-id:date:thread-index:thread-topic
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=lfljOX0UEs3/sSpJkjxdRIivfyTYif+W51y7n1ohrN0=;
 b=V08iUGhChbhX5ggoYld6SRql9frtCnPC54Hj+a2r5v747R3ep0ZRsKPkFMH7q7AzeA
 IQBX+neuYIpWi/Lp1QW/ju5JaweMIZjM5Yk1ldebH/RrIRcOSvlFUESDSdu/1Ew295mN
 kqkCjx/XCP4ONo2MNSf9g3KYO/vUn/cRBEJNZ691NV83tf8h45//bT2ALeg5QxaeZetS
 koWBBW1tb+H1uEyNeSK7Jhw+eUFlzpXGM+LP9LK85OGV2Z/YI2VQtzoe384YkuCpsCj+
 69yH6nomI7urIvdSOcoNYM05lHBY+Yw2toOC0HoZh+rJbCxcUnr5wSH32x7+TG55YZ5p
 Vsyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796901638; x=1797506438;
 h=mime-version:content-type:content-language:accept-language
 :in-reply-to:references:message-id:date:thread-index:thread-topic
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lfljOX0UEs3/sSpJkjxdRIivfyTYif+W51y7n1ohrN0=;
 b=XdZO+NLe1sK6Hvo4T14yG0Phuz5HBMtI6bH/4h0VUfVArfhqM0yVtW0ynMSL6/4J/F
 JCHOUwwEdNv5h9UGYMwOnOHuI8ONakhX9S9OwYkCZJ7y+eO9WtWc7i2peJoxCrK5x+MB
 1fIZEjrWmoWLw0xa7mhw/FV7PNeH297+ZHX4wpGnlo/vnWbCcldZeIVDYRLUL+PFpnLZ
 e+15v+ynZseiaxqNGi4mjmQxjUYkzP0+sKILsEMm6UP1mmierqa1aZ/pOSbJnuvOlKcV
 Q90E52MQ4PLGFV9lEgeDjbz9YYhBRlAUGClXaOb8OI5AfvB+W8I+YkI92Kh3kJ8CBPva
 +LTw==
X-Gm-Message-State: APuU4Z8PkHWrXJbx765InP5+xWzwFJd4201lWaxZ8OtRkFsgfBf4C7sf
 uNRKcTfqYiiTWNDywp5hWN+/+0yHljdcs+SJ90rXN1ms4ELBRoKno7+F
X-Gm-Gg: AZFdTZcwhJfG20ZDKnF1NN/u7SCy71KejRO2hMnOehnilXHEXqvAc5qjM1Fekf3KCAi
 47tjeFwH90rvwcariFRGoub610syZYX+PMXHEdTtv2W/SWPeQO9ERdUpaCo3Y/4U7MDsbpsc46e
 mY8jpiW6YcftHrdKZnHcdXKievFxd0qkTJikpDOsaHRdaXECMgTMBAUtXE8+1ZoOfAPWvbc0Udh
 SA0ADVIYBZKf4IJPbSjZiyMp3WBC1QaHekMvr+MW63r95JUSUobhqVT651lIaT1+IffOuAQQZjf
 Zlezz576jvDIsptPe9nyUAMxdxPGVGf2RjHtKqu54Zi1cdV2KC1Toi+khEfpw8azRzwscmKytFx
 FBx3Zhs9zbIqmzVVBLP2YZtKHzGNmBWj0xqIbkpT9s8ZLP+IkFsDAQvW0NcHi78smcyEOeSL9S9
 sixUIpevlyADeUxTMJ4wRZYAAAksPsORGUGbuw2Gj5DBx2wRb1bPv72x5SzPIJIae7yo8C1/98H
 rcvCGC6kXhh6+lqVhk+uU1MW631hlno09bJzJ+yR8vltd6wvlrQhYGwACB2vBVjhMO2A7FY4vWU
 BdQKQ7hCQkjoyABCRHl2uNxjEoXqdcYOkrHTOE3xFAaWSPHcRd7UwUKwU1Be/H9aaYp3R7MpjpJ
 zKG8rK5haFHjOy4aBJd9AjSIx6UJlHz1PfX50mqm8t2nDe09wXmK8
X-Received: by 2002:a05:690c:e3ca:b0:8b0:acc6:8e5c with SMTP id
 00721157ae682-8b7358ea414mr31172007b3.9.1796901638088; 
 Thu, 10 Dec 2026 03:20:38 -0800 (PST)
Received: from TYZPR06MB7654.apcprd06.prod.outlook.com
 ([2603:1046:c09:1b05::5]) by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b73664d889sm22724857b3.8.2026.12.10.03.20.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 03:20:37 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 10 Dec 2026 03:10:01 -0800
From: Alex Guo <alexguo1023@gmail.com>
To: "anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>,
 "przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>,
 "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net"
 <davem@davemloft.net>, "edumazet@kernel.org" <edumazet@kernel.org>,
 "kuba@kernel.org" <kuba@kernel.org>, "pabeni@redhat.com" <pabeni@redhat.com>
CC: "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH iwl-net] ice: fix 200G ethtool speed to AQ link speed
 mapping
Thread-Topic: [PATCH iwl-net] ice: fix 200G ethtool speed to AQ link speed
 mapping
Thread-Index: ATkyMTU5oMQuxmcIl4olgsKJyvGskTc3OTcxxvMRy4A=
X-MS-Exchange-MessageSentRepresentingType: 1
Date: Thu, 10 Dec 2026 11:20:33 +0000
Message-ID: <CAAi4Z-dd=y-Wtdm1Kb5DcA1ocrQgtoH4n=srmiU3M7jbTa9Bww@mail.gmail.com>
References: <179682524135.3307.16053977307174046577@kernel.org>
In-Reply-To: <179682524135.3307.16053977307174046577@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-Exchange-Organization-SCL: -1
X-MS-TNEF-Correlator: 
X-MS-Exchange-Organization-RecordReviewCfmType: 0
x-ms-reactions: allow
Content-Type: multipart/alternative;
 boundary="_000_CAAi4ZddyWtdm1Kb5DcA1ocrQgtoH4nsrmiU3M7jbTa9Bwwmailgmai_"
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

--_000_CAAi4ZddyWtdm1Kb5DcA1ocrQgtoH4nsrmiU3M7jbTa9Bwwmailgmai_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hi,

Some missing information:

- How it was found: by an LLM-based static analysis tool that starts
from existing bug fixes and looks for other code with a similar bug
pattern. The report was then confirmed by manually checking the code:
ice_adv_lnk_speed_maps[] has a 200000 entry, but ice_speed_to_aq_link()
has no SPEED_200000 case, so advertising a 200000base* mode with
"ethtool -s" is translated to ICE_AQ_LINK_SPEED_UNKNOWN and
ice_set_link_ksettings() then rejects the request.

- Whether it was triggered: no, it has not been reproduced at runtime.
The report is based on code inspection only.

- Testing: compile-tested only. It was not tested on real hardware
(no E830 device available).

Thanks,
Alex

On Wed, Dec 09, 2026 10:07 PM, netdev-bot+sinfo@kernel.org wrote:
Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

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

--_000_CAAi4ZddyWtdm1Kb5DcA1ocrQgtoH4nsrmiU3M7jbTa9Bwwmailgmai_
Content-Type: text/html; charset="us-ascii"
Content-ID: <7478F1DE9B83A742876A8E8430C82CB7@1>
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
</head>
<body>
<div dir=3D"auto">Hi,<br>
<br>
Some missing information:<br>
<br>
- How it was found: by an LLM-based static analysis tool that starts<br>
from existing bug fixes and looks for other code with a similar bug<br>
pattern. The report was then confirmed by manually checking the code:<br>
ice_adv_lnk_speed_maps[] has a 200000 entry, but ice_speed_to_aq_link()<br>
has no SPEED_200000 case, so advertising a 200000base* mode with<br>
&quot;ethtool -s&quot; is translated to ICE_AQ_LINK_SPEED_UNKNOWN and<br>
ice_set_link_ksettings() then rejects the request.<br>
<br>
- Whether it was triggered: no, it has not been reproduced at runtime.<br>
The report is based on code inspection only.<br>
<br>
- Testing: compile-tested only. It was not tested on real hardware<br>
(no E830 device available).<br>
<br>
Thanks,<br>
Alex</div>
<br>
<div class=3D"gmail_extra">On Wed, Dec 09, 2026 10:07 PM, netdev-bot+sinfo@=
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
&nbsp;- Whether the issue was actually triggered, or is only theoretical<br=
>
&nbsp; &nbsp;(e.g. found by LLM and not proven at runtime). If it was trigg=
ered<br>
&nbsp; &nbsp;please include the symptoms, like the stack trace or kernel me=
ssages.<br>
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

--_000_CAAi4ZddyWtdm1Kb5DcA1ocrQgtoH4nsrmiU3M7jbTa9Bwwmailgmai_--
