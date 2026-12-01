Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA137606A320
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 15:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=AiiQzjHn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B61SP9Tl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9F8DE810F5;
	Tue,  1 Dec 2026 15:57:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aKuy6wrFbH-g; Tue,  1 Dec 2026 15:57:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3E831810DE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796140662;
	b=lHSI/O15mVN27kp2WEMQuZR9WWvT60hmBKHHvYemcbSFyJ7SFTspNqA+8xrxoPkzdvo1
	 CzXSCOmA6fRxHxjCVYokpqYeHLVxlNnrjdmNKcmkuGqGMQxLDStggNzgZMHBf+bHalVv9
	 qoF2O+28nlvC/aWyc/j+xznslrvYA87QQb6q61BYKa9+wiY6+nV16zbVdblRQu83VedF2
	 1qsPqadMiIcIw04zQ07L7LEAaghidsJku9E7wRcnGgwIju/2x43uIrbj3PyNHsuil69VC
	 8MQJ3m+giDFNMBrk3+K2kBPVQ3TppD/Rw+2p1hGpc/3XXhcJN3QaCkSYcIGi2zPGAYA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796140662;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3Ej/qanPXJ2budkth0Pi+XtqNSmqJqEW/6y/+vg2vEQ=;
	b=nMLnUtO7J1qyUvUQq3jWDB20ql1+93gbX8rMgg80NgOa3ut6hFefz/9Zw2iTlNVNluVZ
	 j8txn55LvgIBx98TXV1Cjm6L6L0X0J8GGpg2MlULKeAZ2JvHf1pUeDEK83uIibBW5HNJp
	 TPfbWLggWRSSB/Jx6D7PMZduj965DO+gLUQ1wnFLL2l1TZBizB384q+OjNpUpsXA7aaWh
	 p9k+hD7cMytaxkbLBvYGhLbbB0ue2sxrMkvbdktaLrjgfvxxlk8Zn666vbnZRdwqWHJNq
	 sGh8LDzzrzJ/F1fHe4zXZaXrHo1Kff7HFU+KNVbATd/Hbcz7rG2GkWuDM7/42nx60FQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796140662;
	bh=3Ej/qanPXJ2budkth0Pi+XtqNSmqJqEW/6y/+vg2vEQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AiiQzjHnhTDMo/FmxTfgcQ6WTZunKuZKZNvW9n22fP3hw26BGKpSZrTMexMPTtwlE
	 PjcBG44emUHiI4/upnrbgrSJcAPejaxCBFGClOaW7MTTOuhTx+G1/HB2eUIXdhEl0v
	 gcm/75GMZXrmihUl2XGJXQV5WiohDfH8Okg+XdBCpQdbinHsstCHwJvO798B3bmnLu
	 RgtRmYqAt/aGgV5hxrNIz5+8dSG53XIS5r6DdaFXCcSP6cbLBRi/7CrL+ZoYh9sPJC
	 xajA+lqklUZJUNCUmToyBczy0Xyo/WZY89UCoaV1d4ev+fbGFddveCMl3NXyN1f3f2
	 eE2WC11HEwkUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E831810DE;
	Tue,  1 Dec 2026 15:57:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D10154E0
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:57:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C2D346083D
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:57:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c-2MtZ67bxwu for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 15:57:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 19326607ED
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=B61SP9Tl
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 19326607ED
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 15:57:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BD8F76227F;
 Tue,  1 Dec 2026 15:57:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91E0D1F00897;
 Tue,  1 Dec 2026 15:57:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796140658;
 bh=3Ej/qanPXJ2budkth0Pi+XtqNSmqJqEW/6y/+vg2vEQ=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=B61SP9TlWdrHDDW655QutCOhNDhHtCgETF/XcFscUj+hRTRQ3dkctvKQB2FJQvfGS
 5JM3mzsXCVA4GIUqSF5UzkpQbPEKmPzQ55uTaBEcOnGYKp0SJVaN+4XKOCII2h2z/C
 DJrd0iFLpLtTBWXyV77lHRmUgLoKbpo1wRWzOTzJMQBbmNOkexWh7W8uilb9p3nl64
 25htSu0ailpUMZi8pMzY+8jdB9WrTYGclcWrPSjFlK7TDGDK7d4CiIvEgbSlL7mQKi
 rXE+1njv1efBuSgXFnMWZN+7Y+g/QAUT/J4QX70WQcre3GiikGd31fO7bMtv9rQaqi
 gPPv/d/lDQX1w==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org, aleksander.lobakin@intel.com
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, ast@kernel.org,
 daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, horms@kernel.org, sdf@fomichev.me,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 intel-wired-lan@lists.osuosl.org, clecigne@google.com
Subject: Re: [PATCH net v2 1/4] libeth: xsk: Count each XDP_TX buffer on its
 own
In-Reply-To: <179612875384.3146.6108168327530476978@kernel.org>
References: <20261130123737.125432-2-bjorn@kernel.org>
 <179612875384.3146.6108168327530476978@kernel.org>
Date: Tue, 01 Dec 2026 16:57:35 +0100
Message-ID: <878q29ouxc.fsf@all.your.base.are.belong.to.us>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

netdev-bot+sashiko@kernel.org writes:

> [Severity: High]
> Does the sign of this decrement match what idpf expects?

It doesn't, but that is older than this patch. libeth counts XDP_TX
completions down and idpf subtracts the result, so xdp_tx grows on both
send and completion, with or without this series. This patch only stops
libeth from reading the count from shared info that may change before
the bulk flush, and keeps the sign libeth already uses for XDP_TX and
XDP_XMIT.

Flipping the sign alone isn't safe either. For XDP_TX and XDP_XMIT the
completion subtracts all frags of a frame, while the send side adds only
the descriptors it posted, so the count has to become exact as well.

That is a separate fix. Olek, would you like to take it?


Bj=C3=B6rn
