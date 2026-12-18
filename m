Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E765606A333
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 17:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=MFVQ8z2M;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8irWX3n
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3612A41051;
	Fri, 18 Dec 2026 17:35:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0qYQc4B5RGLG; Fri, 18 Dec 2026 17:35:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A351A41081
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797615343;
	b=GDTZdQ6OPayByhDKihVPBP5b9idGmRdrIipvuV2D+V9v3UZs+omvu4yvYWAI6H/nrdO7
	 aCBsKARmuZbACY1VstyF2uMweD5U0r2QHIQ+TxsCT6PIr4s3EA1P1yC2x/dMpghTsdbSM
	 wiIT9OZGOE2eHPBlv2p3Tqxwozsp7mbDsHLwnFZ83EQrEy60adKntiFZyhNjlWVcHX6zM
	 YdS/DCsoLY3MavSUQXBSsUur91wNYwyEFrJ49YLOoJJeaoEI4iEC2Y9IKNEhuWSATfJg+
	 Xq04f26LY+P5Zp52ZX1/xR49f8Mw2ia3MJRBoArCq/o5nY3JLy09vzIJEAp9AHYW9uQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797615343;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=kGUVDvGI+2+S2bx3gvyX3LIfq6xhaHiZZmjKN7g3Ndg=;
	b=G8mZj/FWmV++vdtVh7MNBps2C1Ro3RueE9Qv87VQxYbBT8/j2bcoCHRutdOb4lWf3wKx
	 +OMLz2QMdFbjlIE87AjV4Do433T8G5mdXewhDk8qvAiqRHSjXrrEwFh+DqbQszvt3g4Ds
	 vordPUBe9oKAut7KCTl/W9uNY00PIdUF5fKQjQ3hQG8jSAxStnaup02bvolW7jDjJtrQ6
	 bx4xYXo315m4hrGDzHUzRBrfR3HRoQkxf9Bgjs8PNvtz+32AWddXtKof1uLsrcFu/qaHy
	 Js6jdoG5rLCE40ibBPUkrQrmA3/yp5SvYJNzumibsnxSNrKXSREFI0UQW4YxeRFYL5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K8irWX3n;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797615343;
	bh=kGUVDvGI+2+S2bx3gvyX3LIfq6xhaHiZZmjKN7g3Ndg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MFVQ8z2MqWhv+pHFuz2BSLlqwFsonJM2jX/ZulevJaEDZB3fglRozdE9gl3hrUjNc
	 d6/JfYku23bLVsSx9HZUxXmvfVxrft3gg4AdBBR27nNMR0uR5qXDXBOYtEegdwD9VY
	 cLBd6IFcA3+c4n8hy8R9a5UbM5bAqn/VzXuuMu1Q7vC4iqhD18odB5oPxM2BLOgbes
	 iKD4NBwAo1VWv2DxMWYtOTQtE/eXh9yYxU8a7QW4axDmXIiJPhFtkhNJvHW6k0ZfZC
	 xIRM+3R9PUi4TgdRqTyYsIg+fVAebUSThsUO7z27zc/FM0mDb+uT/drmyDHsfeBDf7
	 GgoTkdlftFzhA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A351A41081;
	Fri, 18 Dec 2026 17:35:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5FB4BF3
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 17:35:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 45A06410A4
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 17:35:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id agSs87EW7sjB for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 17:35:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 92D2241081
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=kees@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=K8irWX3n
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 92D2241081
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 17:35:40 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4EEA540EBB;
 Fri, 18 Dec 2026 17:35:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FCC91F000D9;
 Fri, 18 Dec 2026 17:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797615340;
 bh=kGUVDvGI+2+S2bx3gvyX3LIfq6xhaHiZZmjKN7g3Ndg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=K8irWX3nv/jRXrrHERS3L83u1cQe+ozuDKb7MnDB830blEReTAF4M6AaUZPQ5SK2Q
 +qr1UPtp40hIhGvnlVVzlFjxvbHVRDHB3hq6dw4VLfWcwzMvauDjbY3COjYUkf0rpL
 XFrSk3gcO1R9Gj3qa41ZAvuRPRycEIY7a+P6PLjHKhcS1DHfDxQ7OpSi4dQ2OSY6SR
 PxPRQ93WPtbaJOwQMVq8yUWeCPgV9o3X6mG4iKM8i+Qels0JUUOTqLlQMXVSNro2xu
 gUl1PJqhG1o/oEMY+PG0GqqrNTt+FzSD4S1sU4n00ojGUqQDFFoT5Yy+JeH/vXj/Uv
 LXh9GuB0l+DOg==
Date: Fri, 18 Dec 2026 09:35:39 -0800
From: Kees Cook <kees@kernel.org>
To: Aaron Ma <aaron.ma@canonical.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Henry Tieman <henry.w.tieman@intel.com>, Qi Zhang <qi.z.zhang@intel.com>,
 Beilei Xing <beilei.xing@intel.com>,
 Yahui Cao <yahui.cao@intel.com>, Jeff Guo <jia.guo@intel.com>,
 Simei Su <simei.su@intel.com>, intel-wired-lan@lists.osuosl.org
Subject: Re: [PATCH net v4 2/2] ice: clear Flow Director entries before reset
 cleanup
Message-ID: <1797612760.65f0aa3d6feae6d4@kernel.org>
References: <20261208080908.109246-1-aaron.ma@canonical.com>
 <20261208080908.109246-2-aaron.ma@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208080908.109246-2-aaron.ma@canonical.com>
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

On Tue, Dec 08, 2026 at 04:09:08PM +0800, Aaron Ma wrote:
> VF Flow Director profiles are never replayed across reset, so any reset
> with VF Flow Director rules installed also dereferences freed entries in
> ice_reset_all_vfs() -> ice_vf_fdir_exit() after ice_clear_hw_tbls().

Yup, an LLM found this for me, too, and then tested your series under
QEMU, with an emulated E810 and not on hardware. On mainline, a VF with
one rule and a reset of the PF are enough:

  BUG: KASAN: slab-use-after-free in ice_flow_rem_entry+0x18e/0x260 [ice]
  Workqueue: ice ice_service_task [ice]
   ice_vc_fdir_rem_prof+0x2aa/0x630 [ice]
   ice_vf_fdir_exit+0x1be/0x510 [ice]
   ice_reset_all_vfs+0x3de/0x870 [ice]

With your two patches, that's gone. So are the use-after-free when the
driver is unloaded after a failed rebuild, and the crash when a profile
can't be added again.

> +			if (err) {
> +				dev_err(ice_hw_to_dev(hw), "Could not replay Flow Director, flow type %d\n",
> +					flow);
> +				return err;
> +			}

Could this skip the profile, as in v3? When the firmware has none left,
the whole rebuild fails here, and "ip link set" then only says "No such
device". With "continue" here and below, the port stayed usable in the
test, and the next reset brought the profiles back. Sashiko was right
about v3 that a filter added before then doesn't get its profile, but
that's still better than a port that needs a driver reload.

-Kees

-- 
Kees Cook
