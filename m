Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93347606A32C
	for <intel-wired-lan@archiver.kernel.org>; Fri,  4 Dec 2026 14:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=NMYUGud5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nl2DobWr
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7057861BE2;
	Fri,  4 Dec 2026 14:12:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vArua8dEHarY; Fri,  4 Dec 2026 14:12:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DD3AC61772
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796393528;
	b=iONgq7/TswhgQX58NxASDWWZXfRlM3z1vvyS6xaSY83D2mQQS2EbcBSFCNfYa4QwB1y5
	 a58VFEW/OhFI/YO/0hCezi6itGFVEpMbY0c6bAxfpgb5yVhIKeJj8huezYgJ4a0r2LEVk
	 zRhD8CMlrFtfkbFtacLZTUCIgfi9bcHFDv62mM1r0xZgpMzQcCTNbAedisizIf8Fx3Hn9
	 81UmWTasrE2iW3MApQUo60UoqruY/ey/XqjsdHEHbtdY8EakWBg5VrbURI8KWANht3YmW
	 TChWUuF/cCqAb73E1gDjqr6v0/+7wekaWhUJJb/sg+1ek8OJZpfRSZfsGUuStx/WlQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796393528;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mEW4i4oonWTwPmb0a03nwCWrEWVtoFx+0DuqbI9i6sA=;
	b=ZdG8nEDyBy1znwkAQE8w0L8HmnIGlCO9sM2W2C0/ol5HVIq03aCDfVPI7eCvKPYsWk2Z
	 L6keUC8kGln2Ja22+meZwfnhlckXN3Ud/HZfN6DgUWSjfygtOgjdLPjdMt4EJfrRS9vi2
	 a4gR4iOleW4IQmw769NX7nLC/BgYKl/Z9En9F2ncTud/I6tgVz66wL89YWt2hATQylryF
	 34jGUAl3PK3SGi4ra7proG4j/Lry8p+gjj2gz6YCGUCltAFWC1FeP5dPT9POGpiqUCw4f
	 oVWT4BL78J7yNixogJmra1nAdjxbASdcGK96jU2GqUUmIIdYIGdAK11hc3IL8YPMVnw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796393527;
	bh=mEW4i4oonWTwPmb0a03nwCWrEWVtoFx+0DuqbI9i6sA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NMYUGud5eqfYLJAReb7ZvWRjvwo296wfnAGoe1YJLhWTekxi1y2APEc2OZIifEtmh
	 BB6IAzA1X3IutaFoj5zr8J+Pl0KBeUFGNgeFz4PPmN7Vn1iNm4fnYgXnqO7yvEPcAv
	 v/OUNkbwuD82M83aHyzr1cJUD6fPny5gEKVAW8fINg1BZb/OvAj9LeQAtMRnK7Cjvn
	 5KRpvft8spLrS/yKTpPajeoCw2Py71/tCozZMgZXJ54LWvU9feiSB5awqPhVMk0HxO
	 eQLSzDkGVB73u6TKWmaAAq95aUYwy3au4FjXZEzkXNKDpMxAflmdGvjHTFDoGyzDTa
	 jERATTW96O0hw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD3AC61772;
	Fri,  4 Dec 2026 14:12:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B6D09BA
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:12:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8D55E400A7
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:12:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2jtKV6pwzObY for <intel-wired-lan@lists.osuosl.org>;
 Fri,  4 Dec 2026 14:12:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E19CC40048
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Nl2DobWr
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E19CC40048
 for <intel-wired-lan@lists.osuosl.org>; Fri,  4 Dec 2026 14:12:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E8630622D0;
 Fri,  4 Dec 2026 14:12:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3A391F000C2;
 Fri,  4 Dec 2026 14:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796393523;
 bh=mEW4i4oonWTwPmb0a03nwCWrEWVtoFx+0DuqbI9i6sA=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=Nl2DobWryes7lnq/u92NCo4MMw6juLvZ0BNm3Lm10se8VVtqr4nVc36gyolehNPMB
 3mjo+VhYT1GsAbTcFtabtfkk98RlZQiwaDPFV9pP4No2ULFrlGSW93YatsZv0Ug65q
 fWl4CMlZqo+TrFGe1M+1CFRGkjzPz3XlQozSTfSfOUvKJHocIj2pQXHnzk6IXvLJNk
 kin+HThvHst+kAcnNSnawX8qmy9IZEJa2OdCuzyHHBFqJ9Hefe1B/HZSZ/rQA7ahp7
 N8YV6piiMoth0ZUyN/DWdlu4vKVs5j+rOqOMWmkwAWT9w+QuxT74DdzaDRZhbzuFlR
 JYULhxJbSL+yQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, andrew+netdev@lunn.ch, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, bpf@vger.kernel.org,
 horms@kernel.org, sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, intel-wired-lan@lists.osuosl.org,
 clecigne@google.com, michal.swiatkowski@linux.intel.com,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de
Subject: Re: [PATCH net v3 4/4] xsk: Keep the shared info of zero-copy
 buffers in kernel memory
In-Reply-To: <179638077906.3146.4204032299868924468@kernel.org>
References: <20261203095647.3448925-5-bjorn@kernel.org>
 <179638077906.3146.4204032299868924468@kernel.org>
Date: Fri, 04 Dec 2026 15:12:01 +0100
Message-ID: <87tsktyw26.fsf@all.your.base.are.belong.to.us>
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
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

netdev-bot+sashiko@kernel.org writes:

> [Severity: Low]
> Should the AF_XDP selftests be updated along with this layout change?

[...]

> Wouldn't these tests pass just the same if the kernel still reserved the
> tailroom?

They would, yes. They're conservative, so they pass on both layouts.
We'll add selftest update goes to net-next once this is in net, like
Maciej asked back in v2. It drops the old tailroom math and adds a
zero-copy bpf_xdp_adjust_tail() grow up to the end of the chunk, plus a
UMEM headroom above the old limit.


Bj=C3=B6rn
