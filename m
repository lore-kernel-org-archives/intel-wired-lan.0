Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CC6606BF4E
	for <intel-wired-lan@archiver.kernel.org>; Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=twTdOkHw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGlmTIb1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3887C807E1;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wtxp519Cv5fa; Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9AB8480851
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797239277;
	b=OdGUWZBk5M2mJ20Pbae49IlRtwkq84zLGjo9Efn71S9XpGpzg/PgcVTyt/EGfsq9aPQo
	 eoZ2qglsMuYmhqS1Wr9ZvRuJbtFHoF0WwYg0Mmcy656iWpn/wIOP0chwNSd+EVTCHra/r
	 r0/Hzm/rA6E7BHpk0YKOSbSTYnd/B/+Xj1SshWSeZdoMtPaxnsHoOwkV5ycBTTE7uwYu5
	 VBI48b64Oh0MNGci2E46zHSuoIXhbkAUHeRnIsOtQdpsI+wmNWrRO1sW9F1T8ZRQ9aNNy
	 y/g+FJYpjBO/87MciydNwtlIZLMP10JPlG4JdYJ2JwRGsccTMnGpN4Av09ky9uF4iNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797239277;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=B5g0BHsu6xLTnZ9lgxk0z0lcGuqZcboe8Dkk24QorI4=;
	b=baALhPNevEfHOlMf2562iPZ7HPQbv2FF5sPw9CuzyX4nm98xvbxyYxSrxkPc9mmi7T8y
	 b18V2+VQQwRMKLy8iCHZbdxZwPd5PVjPuwXj+nmWjBTFDadThJe1MpK7w4XjLcuQFkxlT
	 GJlwgQa1tqY/nMS2SncSJBX/nltW70TjPX+phj3vId3ib4z9ik51TOsizOVUuEuL6D3w5
	 AYjVCLi3GMXxMgQ98AaNPTnoB8l2QjPzvWatOdJpLM66R/BkNSFUGZEoCi3kkLq62xN/P
	 /R0wh9T5yL5Id7Hjc2PIYqeR33jIPRZHMguSWr4zz5h3sCVACe2tOMjTeShCCOFsMKA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797239277;
	bh=B5g0BHsu6xLTnZ9lgxk0z0lcGuqZcboe8Dkk24QorI4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=twTdOkHwSqTp4s7YnP5+5UBznD2cg4dW/E7yTxDTYMePH4N+H96su7HNYys3vTZED
	 OifCt+EFwLfeLwyGzIS2abR4pvdnqsSF9fyYfRNmYBnDd7wUPntx8VEWv3Nex7dKbA
	 ZJSHShVogSi1S0oDE6cDCR5vAXbnFB6waPpin3c/uDw/bVRXi6QFurx+nW9rsE5T2q
	 0/JhRo+U3+Etywg9zbir0VFPWMkKMZp6dvN1A4h+lGkIQD+o7VJkKOZToMcEkr4kyY
	 r5FqsTGMqVwkrTT0V4qF3PU+mmDRQmkptHM5+9dIlC6t83sB+Wrf+gXYPQsyeb3eL/
	 QJIbpw7261JEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9AB8480851;
	Mon, 14 Dec 2026 09:07:57 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3EB032DF
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 24178406A8
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iHOUWn_xq1W1 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 30147405DF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=krzk@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=LGlmTIb1
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 30147405DF
 for <intel-wired-lan@lists.osuosl.org>; Mon, 14 Dec 2026 09:07:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id ED97745292;
 Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24CCE1F0156E;
 Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797239272;
 bh=B5g0BHsu6xLTnZ9lgxk0z0lcGuqZcboe8Dkk24QorI4=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=LGlmTIb1V90A8qGr2/emiJfXxOL1BCGn+mmlvfkwfR47G3+Gudy5HZw262HIJein1
 Pdq9n6TfenD/fGyp8FuOBky4rOm99ST/m9f42C+I7WHwxU0y6oWYS1GzRj4Dln+wry
 G/rL7mjFws/oTBky64HShr0KguJc+uQQ9flq9S14epwk9AYRzvchk7uGlNYlGr93SB
 F52dMb6+S8kn6k/jJj8b6tT5ROwYqhCk5t1Kwn9l63Loqff6l8P558YdnHfR3l/bLE
 CdfOI2wltxIFvchMH0iw3bcGrJ/Ish6sAB7PWb5ZNLdVMEpfAL9sFPENc1Xc/6wKla
 5N469QNt4zCHQ==
Date: Mon, 14 Dec 2026 10:07:50 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: netdev@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Paolo Abeni <pabeni@redhat.com>, intel-wired-lan@lists.osuosl.org, 
 "David S . Miller" <davem@davemloft.net>, stable@vger.kernel.org,
 Eric Dumazet <edumazet@kernel.org>, 
 linux-kernel@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Subject: Re: [PATCH net] ice: add the NAPI instances before registering the
 netdev
Message-ID: <20261214-neon-yak-of-diversity-2d0bee@quoll>
References: <20261214082849.2496810-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214082849.2496810-1-yuanfuxie@stu.pku.edu.cn>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 14 Dec 2026 16:28:49 +0800, Yuanfu Xie wrote:
> ice_load() registers the netdev and only then calls ice_napi_add();
> ice_sf_cfg_netdev() does the same for subfunction netdevs.  Once
> register_netdev() returns, user space can open the device: ice_open()
> then consumes q_vector->napi while napi->config, napi->dev and
> NAPI_STATE_SCHED are still unset, which ends in a NULL dereference in
> the XPS path, then in libeth, then in the napi_enable() BUG_ON.
> 
> Move ice_napi_add() ahead of register_netdev() in both paths;
> free_netdev() on the failure paths releases the NAPIs again.
> 
> Found by static analysis; compile-tested only (no runtime test on
> hardware).
> 
> Fixes: 5b246e533d01 ("ice: split probe into smaller functions")
> Fixes: 8f9b681adb44 ("ice: implement netdev for subfunction")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested on v7.3 (c03c1a14507d) with the default flags and with
> W=1, before and after the change: no new compile warnings; the modpost
> unresolved-symbol warnings from the missing LIBETH/LIBIE/PACKING/PLDMFW/
> DPLL libraries are identical before and after.  The patch applies cleanly
> to v7.4-rc6 (292ac9b693fa); checkpatch.pl --strict is clean.  No runtime
> test was possible.
> 
>  drivers/net/ethernet/intel/ice/ice_main.c   | 4 ++--
>  drivers/net/ethernet/intel/ice/ice_sf_eth.c | 4 ++--
>  2 files changed, 4 insertions(+), 4 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




