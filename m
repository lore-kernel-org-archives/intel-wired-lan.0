Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0639C606A32C
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 11:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=7AV1zQH0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxU8Vnwo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D7A19606C1;
	Mon, 30 Nov 2026 11:54:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y6LjIklc4wt8; Mon, 30 Nov 2026 11:54:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 57E29606D3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796039641;
	b=k529w8tlkBLc+UghKATSq6JAu+r5xPBTmRXK5k8S7JTuRBaNOufYSoTi25/2xPUD3D+r
	 SCQzo/zx+NVBSFTNQllnCkQKXIWTYvTJ92q9QveHH6cV97XbHGXXQOFz5YCAOakuP+NOP
	 IQNHJCmodk4MXuTp8TpHv3mTNZ9wzt1+hWfUGgqKWSmp361CkXlDK8gAkILB7iyznLB4B
	 5sdZpuaHlnvKwMv8+6qqmx2PAn3VRRxKu1EqOvCfWCsBCskf6MvVLZJZgzKQKawmuB1w3
	 EMqrHBHHQbQ8l42/OwWrJ7rt3xpHYFF+8oV+Rgwn+FPBPhUWxHS/gIbIq+tUFAldYnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796039641;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ukTFnsPuZPYCE3kP850wvpFrODli1sJeZh7bRjU6bWg=;
	b=MyZb9CK4mMsXNS2hGdx6UGCPSDGQ2JuHYb6DV4fWv5ZUeX+qGS2Cz3Bs3uYwR+3Wy2lM
	 Gpki0sbaE/RzHa5mKltU/C78P5Tiu5M+R3zuU5p+eTZYG+n5ZrXUE4wMqhGFM6TRtepUb
	 7sWBIVyek6kOAX5Br9doEVqcTDoHXEXphxtlrj1hdcw74MzpKQf3PqWJgVNaPzZYb2Vgw
	 14TlilnQRWBtFrQQytP2DWjWsNcVYib2f6IL1CujRv2ZpwBc+gnqh2WAZvv3pU35fSuWu
	 70tb0DeP815FCCsl4queDYpLiPj6asZEMuIdNI2OyRrzVf0+xkjmS9cXmU1oMZBJYbg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796039641;
	bh=ukTFnsPuZPYCE3kP850wvpFrODli1sJeZh7bRjU6bWg=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=7AV1zQH0p3bv8yn16QSL/U3GV13tL0M12XjeFM7gxXHrxnowIVf/YdST/oqGOllW7
	 odRNs1tgCG+owFWFhsVufgRr0u+l22+9FJ9vOvN8rojWZweTfaYNnJf4DnMOFbjJlH
	 3EIrYyBIj99v0GvMKI3x4Cq1gsX1cGgugHPlJVIwwCq+o7L2EplxBrhAwOVNwcXZf8
	 WUkgT46xEongpi9poenNQTghQTbaFsZxQW7iQb+1O8e/3yKEYruR5/FVIwuA0YyaOE
	 ImnEBYWHjezHcYJw81x4K41Bbjahi5ZurgPmEk2VqFqoy9hAn6QxdzasJg/4MkmeOF
	 s5EoBHRa2ZStA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 57E29606D3;
	Mon, 30 Nov 2026 11:54:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 19238712
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 11:54:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 072AF4060E
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 11:54:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IqBLDEyQAMxo for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 11:53:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 526DC40555
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=bxU8Vnwo
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 526DC40555
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 11:53:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B8D6E40672;
 Mon, 30 Nov 2026 11:53:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B08B1F00925;
 Mon, 30 Nov 2026 11:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796039637;
 bh=ukTFnsPuZPYCE3kP850wvpFrODli1sJeZh7bRjU6bWg=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=bxU8VnwoVUgBVZ9nFNPxhR3UsKso6pk4WycGOBViJtVLFOdf/KeiortoPorcm7Y7V
 KhY9Uhw2xbKGPMIRIb5FvGHdaG7w2CMKMxyuiLKxirSEC3dZ02/omUuW0xkpgxlhX6
 +VLM3BDWudm2CPGa8awAwXIizVGACqu8t6vDNSs06YNVLOftkk0GIF5wShW51trbAm
 bLbBRiMU+OVIbGw/KNg5eD1Zq/P9bw+cWk1H92sB0C5vBnoZhguNYjysBxB1BUzocO
 cTmJ3FhYLalVeksuCefI/nRK+O4rxrAeGOG/7DOkhBlmSitAHAFI2SVN/mTcicI2XT
 ydq9jEdnu/dPA==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sinfo@kernel.org
Cc: Magnus Karlsson <magnus.karlsson@intel.com>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Alexander Lobakin
 <aleksander.lobakin@intel.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer
 <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org,
 bpf@vger.kernel.org, Simon Horman <horms@kernel.org>, Stanislav Fomichev
 <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu
 <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa
 <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, Larysa Zaremba
 <larysa.zaremba@intel.com>, Tushar Vyavahare <tushar.vyavahare@intel.com>,
 Jason Xing <kerneljasonxing@gmail.com>, Bastien Curutchet
 <bastien.curutchet@bootlin.com>, Colin Ian King <colin.i.king@gmail.com>,
 intel-wired-lan@lists.osuosl.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 0/3] xsk: Keep the shared info of zero-copy buffers
 in kernel memory
In-Reply-To: <179578945993.3294.13218544631013207467@kernel.org>
References: <20261127142131.3527737-1-bjorn@kernel.org>
 <179578945993.3294.13218544631013207467@kernel.org>
Date: Mon, 30 Nov 2026 12:53:53 +0100
Message-ID: <87mrqq1qni.fsf@all.your.base.are.belong.to.us>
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
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

netdev-bot+sinfo@kernel.org writes:

> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

It was not triggered. Sashiko found it in its review of another series
of mine. None of my hosts receives multi-buffer packets in zero copy,
which is what i40e, ice and idpf do, so I have no reproducer. v2 says
this in each commit message.


Bj=C3=B6rn
