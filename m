Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD4B606A329
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 01:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=icohWDga;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XN9M2hZa
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1898D83673;
	Thu, 10 Dec 2026 01:19:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s6sK5ECijSsK; Thu, 10 Dec 2026 01:19:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3858483684
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796865553;
	b=BTlBPQdeHG04C2m+4Pk7qKH01ro4qgnlweMwo5HCymqBCf/4smJYBFvvnCR0pGqlL5pl
	 PG2WnqkHLFPCoHgqaUQZ9QvCIInsKG2Spd3Wjr+wCQL4/qTTrsyjp0UU334QoNQlHvGLr
	 66WnDx3AwKOhn7dSUAKHTHzsB4od9gmep2ZiPgnMcLMbE8uBl08FAvHIuB/6DgHRgVWF0
	 g68By85pl5HjrCUvMKYXLbw1x9uRCgauXR2oufvqxWC88AAIPfycEk7BDUcoHKhhbEDEf
	 beipkvV3HHRKzAQTvIbCe2coN5D+850jsbF5znEDMjOPbhghUAsw0znou1EYuAyVIpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796865553;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=Up0/pN2imPga9tOlaXGd1XvtiL4QhuHjAmvMLBBpZ2Q=;
	b=Mmvftr3YygY4L/64xamIPGM6LzJhS6thN8O46prHD+dfchK2Sk9ZA3YBKIby6+Ka2iQd
	 DSIR2CNByQGNOJOeejY8NjVt1WK2GKoGqCNoOqq6Ni5W6wnW8RiXX6K/Gj6iByteAXFb9
	 /shOtCd9QItOejY+/zlswDwj0IYa6ugJe7m/Wp1C/LF/XLMIMA0KKyMScWUw0SQOVVfzD
	 YVwxOUSt85GnBMVWInGMNR3TL5b4ZSQTJNrNOCnVq3KjL+RWp0ySAljSlEJeHubYY22p8
	 I8fJSZFAnbEBFeUdxYAH7Y0xN0CPnYb8KohMTXb2JuWk37qYVJaHLdwN3sNlmfE48+g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796865553;
	bh=Up0/pN2imPga9tOlaXGd1XvtiL4QhuHjAmvMLBBpZ2Q=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=icohWDga3a+B2G5v0bPU0VzpobkDV0OXeP6Tqi366kXv376DqVpyBjS1Q6zXZW47v
	 QgXEOHES9+Ux/pxeOc7x+b1870fnesQoRLA7U4/0NKzBekNWa8ewZtaVrO5wakPbV8
	 HlcdZVeDy8XXdbqdqVaneKD4pu+kmXqSNFPHoIyle+kbfQBV1zWkHmNDzM2/EdRbCd
	 hWFTDvBALV6oHNxK9RAdxblkXcIZ2APH0QrKAjRDmaYyU3b6CD3GTcZPijOcrh15Gt
	 DN1Nr81Vj2Xqh59Q1g2ewySARzfTvmWvU15SVby6ohoWKGs/l6YbZHe+8rsO9yLPZD
	 ClU3yeqsljYnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3858483684;
	Thu, 10 Dec 2026 01:19:13 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D7DC625E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:19:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D544D4015A
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:19:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tKrkJf9bEdjK for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 01:19:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A6C4C400B4
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=sashiko-bot@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=XN9M2hZa
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A6C4C400B4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 01:19:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 7C66760606;
 Thu, 10 Dec 2026 01:19:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 241F41F0092B;
 Thu, 10 Dec 2026 01:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796865548;
 bh=Up0/pN2imPga9tOlaXGd1XvtiL4QhuHjAmvMLBBpZ2Q=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=XN9M2hZaMPM1qYpP+jYItbDk1wUWa3V8ceprx+yWjMq26u34BeeC0nGQjkVNlCSbL
 1jm6cfw0A1SrvyANehjJCy6LT1bc/qbGFmDZ3Axsh5ovkxuUlokrRML2EX5au825GA
 gRB07Qbr37UyAiDkpdMbANOPnAWjzu7+AIF5Ct8kSVCsKpFKMp32q04ByJ1Sa9Picz
 BiczH/aIZiB8tXLoUKlmx4CBO6bJU/tVrg+Dbi+b1aIv9m7OYZ9uDeUrpFZ950pX1i
 Tt8D/2x2cC38r3mZgJeqg0DFRZRBspUgXD3Ga3DAXLJwaY+u625SDY7P2I6rOmig6y
 OXChO7iLYrPQg==
Message-ID: <sashiko-outbox-259961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v2] e1000e: add Dell Pro 14 systems to disable
 K1 list
To: "ChunAn Wu" <an.wu@canonical.com>
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261209011831.445883-1-an.wu@canonical.com>
References: <20261209011831.445883-1-an.wu@canonical.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 01:19:07 +0000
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] e1000e: Nova Lake K1 disable quirks untested after recent
  Nova Lake K1 fixes
--

commit 36d438435b860dac7427185471c89fd68f41d545
Author: ChunAn Wu <an.wu@canonical.com>

e1000e: add Dell Pro 14 systems to disable K1 list

This commit adds three Nova Lake Dell Pro 14 models to the e1000e
disable_k1_list DMI table so that the K1 low-power link state is disabled
by default on those systems.

> diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/eth=
ernet/intel/e1000e/netdev.c
> index 64138bf4e8983..6d315b6c51635 100644
> --- a/drivers/net/ethernet/intel/e1000e/netdev.c
> +++ b/drivers/net/ethernet/intel/e1000e/netdev.c
> @@ -68,6 +68,27 @@ static const struct dmi_system_id disable_k1_list[] =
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
>  	{
>  		.ident =3D "Lenovo ThinkPad P14s Gen 5",
>  		.matches =3D {

[Severity: Medium]
Does the hot-plug DHCP failure on these Nova Lake systems still reproduce
with commits 935ce38252fd ("e1000e: introduce new board type for Nova Lake
PCH") and 0177dcc143e0 ("e1000e: remove K1 workaround from Nova Lake")
applied?

Only the Dell Pro 5 14 P514270 (8086:57b9) was tested, on kernel
7.3.0-9004-oem where 8086:57b9 still mapped to board_pch_ptp.  The new
Nova Lake board type remaps it to board_pch_nvp, excluding it from the
0x1D5 PLL clock gate timeout in e1000_check_for_copper_link_ich8lan().

The follow-up K1 fix skips the MTP/PTP workaround in
e1000_reconfigure_k1_params() that caused packet loss on Nova Lake.
Since e1000_probe() matches hw->mac.type >=3D e1000_pch_mtp, these entries
still disable K1 and incur the ~5.8% long-idle power regression.

The commit message statement that 578294b8b60d ("e1000e: Reconfigure PLL
clock gate timeout and re-enable K1 on Meteor Lake") applies to 8086:57b9
is also outdated once 8086:57b9 uses board_pch_nvp.  Re-testing with both
Nova Lake commits would confirm whether these entries are still needed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209011831.4458=
83-1-an.wu@canonical.com?part=3D1
