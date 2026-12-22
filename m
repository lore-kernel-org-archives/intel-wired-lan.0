Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81800606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue, 22 Dec 2026 18:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=nXnZE1DM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxwcMk5Y
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5F7A760A93;
	Tue, 22 Dec 2026 18:40:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FD30SnwFFyxi; Tue, 22 Dec 2026 18:40:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9C03060A95
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964816;
	b=HdI4nxnk8Ma0kA9ZMfHBPk7tuZ7+J1iyXim4O9rrn4XtZzDtT/ZsJFIs8cTmFWUa/Dra
	 9hw51AJ6L/ijamPPHrbpVGQtMO9XqX9/+mCOSV7Ng8rQwmsWPF466a/SX8TSlzESpq2xM
	 7Xg9sfxZlZB6wiXJ14B1oAu0LkjA/5OtcMwveb8QVM7SV9rrtF/JegSBCMN9Z2DfJYPbD
	 U38Gm+np5Yx7+kiOgvIYlMi/go9/q+9Lyz93cEYaCTmjVumzdX9/oAfQFb2GSCWvO6yqX
	 CSmuYrTtNo6MxN5jEMVGnanpqsrWb8J4zkBROfDFgC+6Rh97U5IbQDqSK2TjyJemtmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964816;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:Cc:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=JsYHIg46mufH+DfSo0sroWaAlbC89KEXlWxORvTJaTM=;
	b=J3qKTCBOzGHeL91OXOh8BleISmRgZifY1/CKceKsAlNx2rhpEkZRRkBeORqY2F1iCx/V
	 y3IXno1DPd/Z7qHHVa+vytssnaXq1JX2qYmq83VkI5HK8r5Fg5AlUaZat5Kd8n66hC5bs
	 HEa+JNZ/RG3kDvt68Ufx/8ot/ApxEmM1KLuZ+H0JzO5ShAkJjSYpRINzsT10XLW4gh+8a
	 pHAatt3fPsProCBt237Stm3WtWJhpSwXdrE5loMuWiTQNd3mU1YWjAhE31aDAEZH/XLZg
	 56ZihUNEVC065XZRR74FM3ocuxtPFoPRCuiHMKvBoTfIcBbtuPyUKN3G0l3cqEhf6kg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxwcMk5Y;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797964816;
	bh=JsYHIg46mufH+DfSo0sroWaAlbC89KEXlWxORvTJaTM=;
	h=From:Subject:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=nXnZE1DMrV7Mlc4ug4+f6zamgpUJ0VNAQYy+yn/sl32bjauGtwXpZD/lZ3l7Qgm7d
	 wSevrWm8fnEmxRT3YtKg1ocGpETRjd5s0SZVxq5ik3QzYH9zKJCLNAkBmo2WFMOxIy
	 952H5B/8pgeJg9hwqUnUET314Cbvd17+9qpHaMEjSzOMDZTjwKn0trvLawKlRCjEi9
	 IdaJFUENEIpBcIOku+inAQV1yVo/onrJZ35OYYtfvnh1C28X3MBpclcOB4swarusCU
	 UE6Jt6/t+Dq8rjyle+ZHvmn55sZJPNyieIaLrrlIaGN2INaqu9vVKb+UynWbngBzcK
	 ajg4AFLbxS8lg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9C03060A95;
	Tue, 22 Dec 2026 18:40:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EC934105
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 18:40:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DAB7A60816
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 18:40:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QjSgFnxXqQ37 for <intel-wired-lan@lists.osuosl.org>;
 Tue, 22 Dec 2026 18:40:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E41C460A93
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=jxwcMk5Y
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E41C460A93
 for <intel-wired-lan@lists.osuosl.org>; Tue, 22 Dec 2026 18:40:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 78E1F60CC4;
 Tue, 22 Dec 2026 18:40:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F3A01F000D9;
 Tue, 22 Dec 2026 18:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797964811;
 bh=JsYHIg46mufH+DfSo0sroWaAlbC89KEXlWxORvTJaTM=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=jxwcMk5YKk76V/oLL2o98s3AJJBAp/ZBIt1s939HPr2zwGoHQMw0n1MGrrAh31VLJ
 om4aHc09NEk+0iYXdhjuuPvubi9bed6RHThzbu6z/ETIHfRw1uKf6q7+JyLfK8EjYf
 gpkZB+CHuxIVCK+J4VzwU6bpBQ4dTCBikSZmWWEh61pOjpJnLw7ioBzj506QhHzDGm
 jcCOWmIzB5j39cG47nBZVVarV/KSibHeETPx4Xl5id8AgkT/3OnEWhSaG3EsWWHSDK
 7yHg72j6rHTDMp4aMNicKTxCnfByvWj1VS1YbH+Iv1Xf+UOnLIgx/NYdI51XGhqsDi
 QhvEotyK23G2g==
Message-ID: <sashiko-outbox-284830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 8/9] net: ti: icssg-prueth: free the frame copy
 when XSK zero-copy XDP_TX fails
To: "Graeme Smecher" <gsmecher@t0.technology>
Cc: bpf@vger.kernel.org, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261221183927.15351-19-gsmecher@t0.technology>
References: <20261221183927.15351-11-gsmecher@t0.technology>
 <20261221183927.15351-19-gsmecher@t0.technology>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:40:10 +0000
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: ti: icssg-prueth: missing kernel-doc for is_zc in
  emac_run_xdp()
--

commit 3f4581dc037653db82c0fc1931f758e398ab180d
Author: Graeme Smecher <gsmecher@t0.technology>

net: ti: icssg-prueth: free the frame copy when XSK zero-copy XDP_TX fails

This commit adds an is_zc parameter to emac_run_xdp() so that when XDP_TX
fails to queue a frame in AF_XDP zero-copy mode, the copied xdp_frame is
freed with xdp_return_frame().

> diff --git a/drivers/net/ethernet/ti/icssg/icssg_common.c b/drivers/net/e=
thernet/ti/icssg/icssg_common.c
> index 4a7d1a6f470b1..b1ecdcd5d8227 100644
> --- a/drivers/net/ethernet/ti/icssg/icssg_common.c
> +++ b/drivers/net/ethernet/ti/icssg/icssg_common.c
> @@ -801,7 +801,8 @@ EXPORT_SYMBOL_GPL(emac_xmit_xdp_frame);
>   *
>   * Return: XDP state
>   */
> -static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, =
u32 *len)
> +static u32 emac_run_xdp(struct prueth_emac *emac, struct xdp_buff *xdp, =
u32 *len,
> +			bool is_zc)
>  {

[Severity: Low]
Should @is_zc be documented in the kernel-doc comment above emac_run_xdp()?
Adding the parameter without an @is_zc entry triggers a W=3D1 kernel-doc
warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221183927.1535=
1-11-gsmecher@t0.technology?part=3D8
