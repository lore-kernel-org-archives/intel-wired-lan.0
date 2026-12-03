Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7820F606A322
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 02:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=UcqINHnD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=na5Da2uI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 493C786E81;
	Thu,  3 Dec 2026 02:16:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kiL-1futvfYz; Thu,  3 Dec 2026 02:16:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0180186E6E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796264174;
	b=nYxOKzfMte4J99p/B8dwt+rsOfwYhO/TNDg9/YvTFrUtF51VS3VpbekJ30t56EN1PfhU
	 bE4Ih+4s9Mq94swGSlKHXw9EvXLir1nGm3g43LIfroFSO27zspqyY1b0tk00jUoWXSORf
	 wjK/G1Wn4MZrwuf7HmCOyyS7W8gWaNBi1xdQGWR2EyqtXFlJmyG8X799hQsILZ9UiT9Ce
	 kW9oxxZlQAQ4jXrbZqVdAKyDMO519a3fcG9MiQAIKtvtEGLMUUG8LfGuOSBINtp1oeirp
	 tKrGawb2odSevlM0jYWIX3TWbzEqto52sORT8nC7ofOWuCaL1CjCKTcAV0UYlFruVSw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796264174;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:Date:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=RNiC/A9V/CxmJp7nOE8JTe66g+3+3Au3A13WPrxDvhA=;
	b=gWX01cCSDBVdTNb0nz4670bu601wVcRZmTQS3UeydXC/WwKsGsi/NhvJXTzdmAxzK+Ba
	 0s2aftz7WHlWmk9XcYCTrCYKFzxH1rrkNFgJP7t716AxbbQnhG85gQShIt8toQ6ho6KeY
	 M+Bph2xnLcvHTiz/fvw3GhCGQXnu5cbRyitM21yDdnir7GW7DgAESWfGi2AEVMVzlhvWI
	 RGuwKyvKFDHov6CyKWrT0b6ucY7hc5bNoVOfU9ynWdPgTDA7WdttyJcg4+fdRjOWbvxK9
	 TpDxIUjZKi9W0rrMt/rHgCDAz+OL30hUZL9ZIRrHcG0Ne7WCh2gZygarOhpiRsR9lkQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796264174;
	bh=RNiC/A9V/CxmJp7nOE8JTe66g+3+3Au3A13WPrxDvhA=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=UcqINHnDWQe47DS92eWKs23Wt4Pzn/fEfObHNIsH3yfYDAeN0XLXVXfZ6NJhiT6eT
	 0NwEzNH1uU5jfQMWHsQoQlKu+TEMLTl1toSrFs7iO4ZYxzBxaOV+kVLk4KCoGqxwu4
	 rYyS/Iux3ESwHBGvRMOlNnXqRq0XOVQ1oSLDpuLJlZCeM4jNE4FrFtPg8zcO2i85iz
	 QtoT7UA45IuR3QMkcbi8OGVlX/0o8ErfLvLdZIQxs542kfDL0y85XniRCkDuktbRST
	 6OKLLEoXIHICodx9k5VcwJnsXrIixhESzQNuWx8tmdaeGSpnvStOfrAZhuUwhq9fo7
	 ieLP3jvuxbZ5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0180186E6E;
	Thu,  3 Dec 2026 02:16:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9BD26109
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 02:16:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8DAE16F777
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 02:16:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OX7FlnEE6Ulg for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 02:16:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ADCB16F60B
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=na5Da2uI
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id ADCB16F60B
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 02:16:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 502D2402ED;
 Thu,  3 Dec 2026 02:16:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F2951F00893;
 Thu,  3 Dec 2026 02:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796264170;
 bh=RNiC/A9V/CxmJp7nOE8JTe66g+3+3Au3A13WPrxDvhA=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=na5Da2uIlKbwjvU3SiH2t9C7rDbVGdduGy7pKitM5AOtGy8wbhJRil3KnEgG2zsmt
 vdBjZsRqT1FScPlEhtkfs19iaIo8Ikf9sI867YOOa9AqBqENop8ZReZZGQrntfpdrr
 4/gh4WwUPY1nRhsffV8jx5wEaeUP/dmwgVQZMTHt9/jv1gQSJZJ4P3ZwpqyNKzR/SS
 zhWQxIo/7tLeNfHnOQZyhLvE1E6Ii9Xo1ytE9WqkKyXx+6+b9M/6Co/QPzIuRIPDCQ
 jAaRZjjfe5oz3NyqVcDWIdKNg8KUm58GRvsAsZIdcrkQNcjZl619ANq41yFOwnxpCQ
 p07n4IiWCL8jQ==
Message-ID: <sashiko-outbox-246982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] e1000e: add Dell Pro 14 systems to disable K1 list
To: "ChunAn Wu" <an.wu@canonical.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261202021543.119996-1-an.wu@canonical.com>
References: <20261202021543.119996-1-an.wu@canonical.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 02:16:09 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] e1000e: commit message omits two added Dell systems and K1 fix
  explanation
--

commit 6181a2594f01a8768565fc4fa97addc147968fef
Author: ChunAn Wu <an.wu@canonical.com>

e1000e: add Dell Pro 14 systems to disable K1 list

This commit adds three Dell Pro 14 systems to disable_k1_list to disable
K1 by default.

> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/eth=
ernet/intel/e1000e/netdev.c
> index 3213f6dc123d4..3c4e453005ec0 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -67,6 +67,27 @@ static const struct dmi_system_id disable_k1_list[] =
=3D {
>  			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 16 Plus PB16250"),
>  		},
>  	},
> +	{
> +		.ident =3D "Dell Pro 5 14 P514270",
> +		.matches =3D {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 5 14 P514270"),
> +		},
> +	},
> +	{
> +		.ident =3D "Dell Pro 7 14 2-in-1 P704270",
> +		.matches =3D {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro 7 14 2-in-1 P704270"),
> +		},
> +	},
> +	{
> +		.ident =3D "Dell Pro Precision 5 14S PW514270",
> +		.matches =3D {
> +			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "Dell Pro Precision 5 14S PW514270"),
> +		},
> +	},

[Severity: Low]
This isn't a bug, but the commit message only describes the link flap and
DHCP failure on Dell Pro 5 14 P514270.  Could the changelog also explain
why Dell Pro 7 14 2-in-1 P704270 and Dell Pro Precision 5 14S PW514270 are
included, and note that disabling K1 resolves the issue?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202021543.1199=
96-1-an.wu@canonical.com?part=3D1
