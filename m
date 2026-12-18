Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BBD606A339
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 16:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=l8sFWHCC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XV6xWeIV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 330C0408D2;
	Fri, 18 Dec 2026 16:23:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vsGwOu9Dzfas; Fri, 18 Dec 2026 16:23:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB50A40719
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797610991;
	b=Rc4hIpRD4Mny5M9PITKvZM1Sa3LThFjccCgSsPdv7RpKhZSnXwYEJrEW7acla9ryNF2l
	 aiE4FF5xCCCw4HH+EsFnXxmwxM4d3B+WZjKXuH4ky46tGbiilLVyNoNqDttPFwqEIzN/R
	 tJNeQj/vHMo8lHSjZ0ATdf9vsOaD5PzWWENjl7R8meacKaqvPHSx6A0hyPLT65RA+GLrt
	 R62wWZphdtQSt2F0VSVn5sAc43gjLCQP7a8RsVNQtAZQHHCX922EVbWmPk2Ld4FGqqDwt
	 iWjT7gf4C1lW2sXmHa0BDAX+MBCGr93cqFxa9XZa5SUJLVt4f3/Gk+6VCtIieVKlK+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797610991;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=b/7yNnKe5y+V4a9hM7n6b7lS8KpBwPMMdUaNoReTjxdSOVq5DMpF/2fWTYWBt/lddVKA
	 wvEYhY67bvqbasRuwZOOYXSLLhxsg079dE9a1uVr4ZXZu65G/r+hF+mt3wLvwsEJ85e0y
	 g/4sy+CMMvJCLSogSg0hXAVT6l90qBdsyNuiK4C0PLFYqyavVbD2TmBd0PXUfoTDCt1EC
	 bYEWNSTEO646VicXwFUxQiy5EcME3gZaV/YiFKCCR6bcEH3VY/AfFxOtu97rEaZ32eD3b
	 hfBQyvShOivrdYj4nAGdQ1yM1L/IY3Wa1YqgDWOFlSQ+iAgpB4/S228Jl9zAIsqZ6vA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XV6xWeIV;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797610991;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=l8sFWHCCATbGM9Y9YiXgmG4epA4FT9pOg//q/yquoVWcqUMRzizioMlx2bPVEhb/Y
	 g3F2gnXpEf3JI9px4JAzuFXTdAE5vDnWOqhcUb40BWgnrOFxrT1yLY4cC9oU4h7iYn
	 iYGYdDzjWsBLYQSf8bAt087aiCfldvlc4Bt2dVFLfs5xAh0Afrxvj8SVUB5JREX8sA
	 04xEoytJFbAPdECuiCWtxhYGZs4sumN851TfT86Jf/97BG1Shd6wzDbEiykFXExwqD
	 jTUbNhafC4amORROJhc/LM8Ewt3Tz5wj70KcJmC1IBpd1z55eAquXezCzaxsQlsGtv
	 WI8WJ7kq1rxJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB50A40719;
	Fri, 18 Dec 2026 16:23:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 870B72B1
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 16:23:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6D7D540719
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 16:23:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qNC9Z_9q2ZXf for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 16:23:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CD8C840634
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=netdev-bot+sinfo@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=XV6xWeIV
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CD8C840634
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 16:23:09 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id EB4D044E74;
 Fri, 18 Dec 2026 16:23:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F031F000DB;
 Fri, 18 Dec 2026 16:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797610988;
 bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=XV6xWeIVKKIPKtOHbi4DTsge90B3dB1Zu3yHkGxxsm3GW7VRDP0Hh5UBrrzErq8S7
 bVrPuZhrJba4WMU7Dx62cGX491K43kxbYhRN0D2Vy3vS20ueZEF0g/6ysjJtrdGTWg
 Qq7GTI/aga8+PQGXSnlHHBJsRgmHXlV2Jp4WeJLpizeMFhRLH4GwtKSQuc0feWzZPb
 4kdh8ahW9XtMRHNCPngfWdHVkGzxpWHifti3xaIONsOSxPpNsJbihXXQ+WsQwddDe2
 h35zN+MEFIUzjbwmVUbZnTZlW6fvypVp2oJpPVfSGaUmkRcciKRq04AQYVy1h79AK/
 Ujfgo04Am5dLA==
From: netdev-bot+sinfo@kernel.org
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Michal Kubiak <michal.kubiak@intel.com>, 
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH net] ice: unmap the fragments of redirected XDP frames
Date: Fri, 18 Dec 2026 16:23:07 +0000
Message-ID: <179761098744.382735.6367462886115926125@kernel.org>
In-Reply-To: <20261218102918.88855-1-fourier.thomas@gmail.com>
References: <20261218102918.88855-1-fourier.thomas@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
