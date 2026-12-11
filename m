Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A99606A31A
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 04:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Rrpk7GnU;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6A5+EIh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 207FC605D1;
	Fri, 11 Dec 2026 04:13:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yn3DX0zenC_L; Fri, 11 Dec 2026 04:13:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8164360661
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796962416;
	b=jN7LqVurwRp7yOXnyT8W/QCHkfy/zjXRHar1X1/JUKOh7v+b1kDSIri/b2e3kkgNU4Ii
	 XzRX6VipyObASglK94y3q8n7cVzc4Zke5K1t3ucOquTjzxMvu6QckyPwBgCyfbqcf+fLe
	 d9r2YyP31p/JSLjeBMGxZHUxNQj9Yk/od0pUDH9s0MrZSGaiUgr09mgHylcl4WkRJ8ejr
	 kvhQGQqNUlBjC8T7LpLl6imc9PSitQYKPZ9uWnajzlxpitIIhcs2mqC26zLSdUKfbwDF0
	 aiOWVEuSS1Rl+hnmfmoJOIqWBIZtnRQ78EoIV7DZx/uw+kQ0qxeTxmbkg458OHvju8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796962416;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=jlLTthJc7JTJybCofe8KS1ZMRPszm/0zMPDJ5dmVzJ8=;
	b=nwp+1FRn72KqHziEJN2HQz670KBuraU3tqC1U1xMlTmcReDIRfK1EN4poKoaM67zvNui
	 ZD9te34dpVbFvyDqk4sTsxTThAy0M2QwtsFtt310zHzWl4Mo0gobanMc1sXNQHG4JTTlY
	 lH2dqiZ51ZUgWE2+58cTNPTAPM+DpUFu7+7n3luTsip/LEzHko/K2haFjHjSO8/IhUdDP
	 TmrfdzF86O+8izdGDbAs84yl5QnuD6G6VFjOgSNvIPLu65u5SsH8zkKUPdxDHUJwuSIgB
	 MlSLiBwe4VMLWx0tGf3sru5t9y4zGUwuNfRPhvu4AgzAuTw4e/uPW/kEeodVgT2IgwA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796962416;
	bh=jlLTthJc7JTJybCofe8KS1ZMRPszm/0zMPDJ5dmVzJ8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rrpk7GnU91aGDvLpofWk0PliGslcKRGbuzRmW7po7TmwGMywn2J6i28r0vYyeHoLN
	 cYtpknpqCQ1IBfxnYLxSz5ztifdRsKEOGSJ21lgk+yOTJlVvndserZsnYTuHyW8sXR
	 2t9wiXetbXLmML7Zye5IK4oVQq4AJ0CUfMSeiMmFfo1uP3J8YAEOc+tGZ3YFWh0v+i
	 oQ2Wg3GMkTxu9itzFB0LGoDBfod0Er/ru4X5pmb92sw8qJBC1dXpOxAANztOEjyiYc
	 FyX44DHyqU3l2nM+A3Mx40SpQjKllxi60Y+qTz+OE2W8GM3XhtkYt5q/RPSvY7ALYH
	 kqPU7t6i1QKTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8164360661;
	Fri, 11 Dec 2026 04:13:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 904AD778
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:13:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7637E810CC
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:13:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z_eDwa17zgJR for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 04:13:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B24B4810C8
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::832"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::832; helo=mail-qt1-x832.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=x6A5+EIh
Received: from mail-qt1-x832.google.com (mail-qt1-x832.google.com
 [IPv6:2607:f8b0:4864:20::832])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B24B4810C8
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:13:34 +0000 (UTC)
Received: by mail-qt1-x832.google.com with SMTP id
 d75a77b69052e-5364042eecfso6169091cf.2
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 20:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796962413; x=1797567213; darn=lists.osuosl.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jlLTthJc7JTJybCofe8KS1ZMRPszm/0zMPDJ5dmVzJ8=;
 b=x6A5+EIhI6CuyZDXtAdfu8+FZdcLgNEzHe5OdKIXZahGjTGEtwZHYt8QsrUL60GHYP
 mI1B+xL7+BNY9fqgi74a5Qj1WtCtYYL/MwzqxfcIltwWAFMyzuLg8vyPb1tzrHoRApNa
 M4Zna+/FA27c65U7xzx7h+nEbl+S7tmDrEfsjphL7uRRhFeSi0XkEif1zku7iXrqe29f
 1p/238AI8rivlO1ExL3eTr2mGkW1bCgtNFTDlaVAwZlcxTe/YOfq7sOc9UCc4qmgZuX4
 8UpQ1mcGglZuIPvQw1tMKAJR97EzmDixhgFcN2rXYNLPuENIjxmSFj7g94J7+7G901wx
 Pzfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796962413; x=1797567213;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jlLTthJc7JTJybCofe8KS1ZMRPszm/0zMPDJ5dmVzJ8=;
 b=ih2Jrfp3lwBARSChkbEBRWzsvzqRyLI+hi97Cld/3FwmWDiozmcyP2hJTwEzvaPJkJ
 QfUGYPCBuU9eEwctfNLn6JEXu+cQiXeV71IjrQkbBvS26TxslAHWMNm9ELBy0Pbo4n9z
 JqlSJmDeAIC0qEhtOUhT2OLuroNauI6XpNXYL5UxF5IB32qndGugPmLWnHtN6LyX0ZUM
 tzF0vusGsfMljxtN9VqOjTBaSc6ucdme3sDrtakIXKS484VyzC8ptXaU6LCJNSV1maMI
 J4MED/8m0IK94iETkyIIwx5XXXOlNGut8sua65od2JuPU6g5KHByP3/xbxitP+v5tfQE
 RJkg==
X-Forwarded-Encrypted: i=1;
 AL+hErGO40z3TYUc1XOSD6OMQu+n1PeGMlbgRfCSg82IyIC7tdLYSvFnpP7d3pE8UqMpFFBDCnlHYDzJQqiRKPt2mIw=@lists.osuosl.org
X-Gm-Message-State: APuU4Z/fJbha7m5kUlrNvYnsQSWE8Ewk2UVCmGh7owtL0FgpvGEDLgU4
 GCnXK1tjQa04M7lar3i1HzwBW4OVxdO/ktFeI/cyKHhUdiKd+zhyIClM+F1B5/Q8yQ/54X1y9EF
 l7ARWvm4GJNL+SYNAkxTlhE6x15Y6os4=
X-Gm-Gg: AZFdTZckAB+Hm8MlT4Yq5HMVCQ7V/vOfimisDRQxnIwjkIlsJkWVuf5wBwJX0CrTNWu
 3cGp1EBbHpJX+jfATQNEJk9ZVAsUqFV2vYFlc4YHnKxrwwGlJo9Za2pWqx6yBAvOXcQkwn5OWgW
 a8lzGWJ7ENirvnoY+9NTbxfTvqJuPa8JM+Zs4fka/ZxWtRmtihAgxS4YVfDco/eqH0d2Zk05sWe
 1CJcOZFr6iqleO7oY64yOIsGsc9DPcFT9eeTb4a+8kFpWG2ch2Xq5P6+wu1haRy+Pzf6U9Zhee1
 TTa27yJf5uB27STTFBV3tZUTddT/y5g8DrURFkbXiN8dzY647VBHu+6hae1b6EaUwEqVG0vgL9T
 1No+wnMUY2Rs8NsKGLMtfQ9NN/nQ+8fmSjVS7VzWRSpLOHl8BaO1k9bC8/E3X2CuYLoU+
X-Received: by 2002:a05:622a:1393:b0:536:7220:1d37 with SMTP id
 d75a77b69052e-55e99106befmr29245191cf.55.1796962412887; Thu, 10 Dec 2026
 20:13:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <179682523132.1752600.56310336593378823@gmail.com>
 <179682561290.3307.18334123472131415324@kernel.org>
In-Reply-To: <179682561290.3307.18334123472131415324@kernel.org>
From: Alex Guo <alexguo1023@gmail.com>
Date: Fri, 11 Dec 2026 12:13:20 +0800
X-Gm-Features: Aa3M54qefiH_SRM35DlUO4pBa1AK9T6FdxM_0I3LqlOmbZ3JNdW-itPqiGZqD4g
Message-ID: <CAAi4Z-eFyCzNO7KGGB0_YiKFvnOax5a=RoUMYQ0RXOSUhYv=Tg@mail.gmail.com>
Subject: Re: [PATCH iwl-net] ixgbe: report active DA cables as direct attach
 in ethtool
To: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, 
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com
Cc: donald.c.skidmore@intel.com, intel-wired-lan@lists.osuosl.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
from existing bug fixes and looks for other code with a similar bug
pattern. The report was then confirmed by manually checking the code:
ixgbe_identify_sfp_module_generic() and
ixgbe_identify_qsfp_module_generic() set ixgbe_sfp_type_da_act_lmt_core0/1
for active limiting DA cables, but the sfp_type switch in
ixgbe_get_link_ksettings() does not list them, so they fall to the
default branch and are reported as PORT_OTHER.

- Whether it was triggered: no, it has not been reproduced at runtime.
The report is based on code inspection only. The effect is limited to
the port type shown by ethtool; the link itself works.

- Testing: compile-tested only. It was not tested on real hardware.

Thanks,
Alex


<netdev-bot+sinfo@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=889=E6=97=A5=
=E5=91=A8=E4=B8=89 22:13=E5=86=99=E9=81=93=EF=BC=9A
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
