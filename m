Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A94C606A329
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 04:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=FTDQC+t6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8gQkK+3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5C8F2810C8;
	Fri, 11 Dec 2026 04:13:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5-et2WyRQTm5; Fri, 11 Dec 2026 04:13:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C1885810CC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796962429;
	b=hH4ltvYYiDwcBsLC4dI+TUo6WToxvaO9aQvOimNzxfWrDYjI6eN5JjiY05tg4jrpfUVT
	 RYaqma2ZyuHrx3M79AoGb1Op8uLtalAdxqwgcQzLauXjmOXBK2o7epvMcMFRAmd3IQQrC
	 zu9RPbH6EzpT+1mCtLEHOMA5JAZ4DoStg3n8LQrnb3AakNzXczqPm7l3XY24H3Jc7anCy
	 DfWlr+hbjY0Xqj1o82O8xuTShRaE+xMKA/kHX0LxxbZ0JA88MP3dl9qbF7QqNXGNvGy46
	 +3TRL1sn5OrUdhIVzTnFyhXSlWg/ap9hlMY3UzyMw3UXrRSETkB3xD2SWZ06F/wAGcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796962429;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ivFaw7p53Qt0cKenMy4Gx6JJNL2X9fGVAunZMZW3G7Y=;
	b=O5winBiP3dsJCyUQopONgdU+7PupV81Pt+Inluh7KrUmae6GV2RZKw7YjMWSHXbKsgq9
	 FQDaqU3fODX8VZTFyxjByp7qBF5qnSGWTptGZ8ocGE29+ssD8sWDM9A02PRSQYWTqnglG
	 76aT368cIMtvPu9YdbpSYfnbFK2JbidVlDBohrVty2kbcMLwfpvvNYgbXXSnfjNFCzXml
	 Kk+TzbmOhegn+nK8BYV6+KKGSIHhcTecAUFouJRTMfIQWso505AXEwDpE1rtDl8ALHNjg
	 5k+DPVApV7HRRz5Nj3Qzub+nfeXcMNIY0r+ENpLzwwMdvDuqnxKECppNKOGUhGEiy5Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k8gQkK+3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796962429;
	bh=ivFaw7p53Qt0cKenMy4Gx6JJNL2X9fGVAunZMZW3G7Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FTDQC+t6OoHCwwwMH3RLXHSo4Mhs400PSMfUjClKC7aNvCiBOC+fI8Dj3HZNVC9nG
	 VihyiVSCCXHcQkzJs5i3jm0DwzkaYPopt4FxXmlnPdUcrFiQkBmuInCQqm2a0e7cQS
	 Drk3aHjeHrDP6272AYcDEAIzNcanYPJuTR5lf+JnGGaCSeMV5FWMSeSq58KvBi+jeu
	 4pig6S4nd83xNKz3/TJXva0UBmETrNnVBgzv3kTbMiBbMGEZKBFrzn5YMbqiw7mXRV
	 S+Y34NyRMZjBn3jjCPe+S3QZUf4F3KwUrIVvT+MP7g2hjmEdcqCBAnCV+wgt23Rtdh
	 9EvAzBrl70dpg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C1885810CC;
	Fri, 11 Dec 2026 04:13:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 66C06364
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:13:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 588EC810CC
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:13:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S9-tfce_tmS2 for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 04:13:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7FE90810C8
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::82c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::82c; helo=mail-qt1-x82c.google.com;
 envelope-from=alexguo1023@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=k8gQkK+3
Received: from mail-qt1-x82c.google.com (mail-qt1-x82c.google.com
 [IPv6:2607:f8b0:4864:20::82c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7FE90810C8
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 04:13:47 +0000 (UTC)
Received: by mail-qt1-x82c.google.com with SMTP id
 d75a77b69052e-55e297d7a51so3173371cf.0
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 20:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796962426; x=1797567226; darn=lists.osuosl.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ivFaw7p53Qt0cKenMy4Gx6JJNL2X9fGVAunZMZW3G7Y=;
 b=k8gQkK+3neh4gcidHoQ19VJl5oQ7i9yuEPvpY1EuGx1yOJ3avqitIU/e7aPknFeCmV
 g8LPj+a6dKz7h1MqsALuyjbzVPNX8Fghj4HSDGqfSLsWg8jWXcc8OP2mN3+gKmg6ca8V
 Yydv0YhLu1TTTvmdpVGsYo5UpyvWL4dTKm1hbiT2eoyTk/vTuCYWvaZPoka7Ea0KsWAU
 Wgt7gyKVWdvOr1x6eULCEBscYPRvbZ5IfXqabhpSgeA+opdadpd0Ofrd6Dx2lCHWl9mq
 8fu/diR864ymB+I8AIyuvMC3HR9b4MFKM2hFJx4QZkmTEwJ6dxswyrup3eghs9gK3VIi
 Faow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796962426; x=1797567226;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ivFaw7p53Qt0cKenMy4Gx6JJNL2X9fGVAunZMZW3G7Y=;
 b=zRk+G7TA38fVLghySa2aB0DzIgfwcEoAUOwcaPpyrcnP9ajKkvplNdEkO6/EUkwAgH
 uh+Xrkr1cf/qsDM+gW67s8e552xmOcfEGbiOggxqCL++Xub/oPxjvhxG44Myd+3MuBZb
 nhzU42DZ//08qHaKU/F2KeOZONA0/w3xf7wKcDfVJucZQgxt/uB3Fe1BizHKBqeNTjtx
 w8d2lIwBMl2EMBpgyn5YzYnj2icQN3FhBmSBepczBqPZkaedZTjqdLIi+LmEQh1FBTJ4
 0B0HPsS6s5lBCgPEHiazkGOgl+2vKx5Bs18xLPOBF8Ndni7DxklNxG1QLNLEiwGZwDcZ
 nF/A==
X-Forwarded-Encrypted: i=1;
 AL+hErHxv3A4NpznQ2fzH0Vo1cKisK/Fs+EhfP+OdZeAopOsLgeyjp09adWvHXj3ptYBSqU4j0WhTQV+ObdnMicgy3M=@lists.osuosl.org
X-Gm-Message-State: APuU4Z+bagVWKPciorRV6WQddZQlZ+KjHcqZlWG8QH84SZrXA0rxVuH3
 5w2wJlovtpO1VE6HDcDsV2qTLZmTCSbCPTd/DqnoDK5iATHt97CcOswSJoSCNmDP0qejWfJNOYr
 OiL+471bNXyEwO4H0JqcptIlFnSQUHzzSgw==
X-Gm-Gg: AZFdTZeq/ePM629b5LJ1a5rcYdEhUx/IJT7+id50UUHH5kEyuAxibUst3WA7dg+v/Hj
 f11SLRNW2XNF0jw2djl8bDlO64AsyVZmxCjBmX/nG3okINpMjS7pubfRZsRHCNz/gtH/6WqJ+6G
 VRrS7FtOc85gPm+mw31G7E/gQmROQCCeHrdfwCwgdQxg2Z/8tN/0XNrExocrT86Y+tTAJZnb8cD
 AWyAA0AJjn0ZsVJMQOwPCvrohFtG5/9E7Ii0OzuKGxkuUPrUuTuiN6sp08aCbz9QP5p8GRfgOS4
 OD6bT87WrvwSVV8WTdjB1gOtksDqYh+NUjB5Ydreo7xTHSwgrNEKEW85XHtDXHMCKXZRDsF45k8
 yuX6l7ACTOBK3015AY5veHfF7J8ekCmFYG01Pv5A0lGuTvDx1beDkMP96YfsSNMjYLarm
X-Received: by 2002:ac8:5f06:0:b0:55d:5168:bdfb with SMTP id
 d75a77b69052e-55e991c114dmr32180121cf.15.1796962425939; Thu, 10 Dec 2026
 20:13:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <179682504540.1751088.2207882516178221625@gmail.com>
 <179682525332.3307.7838914655527127855@kernel.org>
In-Reply-To: <179682525332.3307.7838914655527127855@kernel.org>
From: Alex Guo <alexguo1023@gmail.com>
Date: Fri, 11 Dec 2026 12:13:34 +0800
X-Gm-Features: Aa3M54rSoIP3omp3ROGdCTE_A1FoLWlXu25_1APimHSja49WYjNvucPAYuTXrOw
Message-ID: <CAAi4Z-f41xyQe55mk10r=r11_RJp1uPeaJTUFMAroDUG3ehh2g@mail.gmail.com>
Subject: Re: [PATCH iwl-net] i40e: report media type BASET for
 1000BASE_T_OPTICAL PHYs
To: "anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>, 
 "przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>, 
 "andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>,
 "davem@davemloft.net" <davem@davemloft.net>, 
 "edumazet@kernel.org" <edumazet@kernel.org>,
 "kuba@kernel.org" <kuba@kernel.org>, 
 "pabeni@redhat.com" <pabeni@redhat.com>
Cc: "jbrandeb@kernel.org" <jbrandeb@kernel.org>, 
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>, 
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-2.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Some missing information for reviewers:

- How it was found: by our LLM-based static analysis tool that starts
from existing bug fixes and looks for other code with a similar bug
pattern. The report was then confirmed by manually checking the code:
i40e_get_settings_link_up() handles I40E_PHY_TYPE_1000BASE_T_OPTICAL as
1000baseT, but i40e_get_media_type() has no case for it and returns
I40E_MEDIA_TYPE_UNKNOWN, so the port is reported as PORT_OTHER.

- Whether it was triggered: no, it has not been reproduced at runtime.
The report is based on code inspection only. Hitting it needs firmware
that reports the 1000BASE_T_OPTICAL PHY type.

- Testing: compile-tested only. It was not tested on real hardware.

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
