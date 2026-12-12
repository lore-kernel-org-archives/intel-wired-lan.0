Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D740606A31D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 15:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=x+8MWTuZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ab6xrWs6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 00F19606C4;
	Sat, 12 Dec 2026 15:11:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZQ1Kt0dVvD3a; Sat, 12 Dec 2026 15:11:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1F5EB606A2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797088304;
	b=dh9N9zzlj+Q4rBKjrqeb2GgqHWi1TmHXdxoxh8BJC/u5WJeGOVa6dekfAL7f/7iYIWJz
	 iFTA9p6re7rKvt9EbiPq2VfO2qb+QgpZkw1iLUbHevoYziN+DhnXV0SjPp1avQIjZtuGk
	 EuJijt7grYH4ODZJdWTtSCqmBvu9zyv8bzMcANOEdNfhxOeDmXP7cvUnCLVdFIo32BSHQ
	 p+RmQ0m25hhlN/iIwaAneYddWV+cvsmbizv2AibI9ehGIJIobRoIZH2AyKhSQas9LBYu5
	 kN4/jXkK3Cv6XlCi0+Sfms4FLV+hCnpXwejmkCe2As+s5HPMKP5BcCY/uY2Uyd4nysg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797088304;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hz0QAwVTbigD/5rhVN7b5g7LvvPw54Z4DzsWCNBAi3s=;
	b=muHkMr1uJLo1DMJPIexHCpBWQrkX0IARnagKHj7L045yyWLxvzVcWfZ1RgF51aoV3rHg
	 Du6sx/09GlkAuccBh5KztxAHATILNvDF3tPGv+gKONhwEBzahOShqwvJFdP91RXDBZIkE
	 FPk7VAnwSZ1h1zEUOiBU9X3fxfxf4Q0j+sT4vg1KzywbNEKIaDZugCaStK9o9w/JalGn/
	 UwXb5RwKxwUn4c7xYxzD4vbkjKY7dKYjcLa29W/etOJ4HH84C8r8T6WzDvrt/OT7RDoSG
	 KuyXRtX6gOk2Ik7uQi8tpppTjlo2Rt9fZmgpDYE8jrpz4m36mctAklzqvwRghmisbTw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797088304;
	bh=hz0QAwVTbigD/5rhVN7b5g7LvvPw54Z4DzsWCNBAi3s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=x+8MWTuZlw9fro57ETzN82163lj2y7Z+ru4n8KafBaAmXhzersrKVKlcVCl37fPeY
	 DcflOk3o6oJQNJmKKONB/O39eAVMQypHQb0xk7bF4AbMQuYIhQ8FtcsrOoBHBNHAwb
	 xu8RB9zo0RSp/3fxjNpT2wOaOjA2JgZcSWJM+XHWBlT/3Ks8mA5BSFnD6/JsEoZGMr
	 5ZxnS+Fg8QMPjiE333YyHA4HXkMhOxVhGTGXhi/wFGYjmjCdGs1Sb32krYV1Fo72tp
	 un3Tx2bzeDfCBDDrZ1XSfBYUABOQ7zgsd4OSw7oSySXEqy2ozLTYd8BvPuUZamTV93
	 rDX48H2vHvWNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1F5EB606A2;
	Sat, 12 Dec 2026 15:11:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B7A86325
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9B0DA40C5C
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lz-QLmLyz2wR for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 15:11:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9B17040AAB
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=Ab6xrWs6
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9B17040AAB
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 15:11:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id C6FBD6184C;
 Sat, 12 Dec 2026 15:11:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A74371F00936;
 Sat, 12 Dec 2026 15:11:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797088297;
 bh=hz0QAwVTbigD/5rhVN7b5g7LvvPw54Z4DzsWCNBAi3s=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=Ab6xrWs6j+NpjXyEhA5PgouoSF5qq4dHIPGj2IOumqmltl1oJ1W8E/JsBhGw+nLPc
 6uxAsHhPa+ypycq3mdgvAhdtHqVNjFkt9+wKcVtWLDsfJWes4oMi4Lz3/XSCwVU53T
 n4VKi55N+/eYqPdZLpWPp0iU/XBkR19JE9We3SjjMWj+6VOQLqKO57QJRLSIoG91W0
 7iE4kK1btussr4QtyiNovZa/HFytHxl4TqJm+AA0aDx7NCMNBnGNFPf5UExuPHKBJG
 kdCJxfKRB9m9mydxnjk+b5O4CPWfu5VaxBa2DVC3JwGUkWkFlFZOLI0XMBHfCLs3TD
 gkHXIYIDzpbrQ==
Subject: Re: [PATCH net-next v2 05/11] selftests: xsk: let a received packet
 start inside the sent payload
From: netdev-bot+sashiko@kernel.org
To: magnus.karlsson@intel.com
Cc: netdev@vger.kernel.org, magnus.karlsson@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 bjorn@kernel.org, kerneljasonxing@gmail.com, intel-wired-lan@lists.osuosl.org, 
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com
Date: Sat, 12 Dec 2026 15:11:36 +0000
Message-ID: <179708829624.3148.5056770334165379427@kernel.org>
In-Reply-To: <20261208120959.1194255-6-magnus.karlsson@intel.com>
References: <20261208120959.1194255-6-magnus.karlsson@intel.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] Two comments added by this patch describe the new `payload_off`
  field wrongly.

--

selftests: xsk: let a received packet start inside the sent payload

This commit adds payload_off to struct pkt so the RX checks can validate
packets whose UDP payload starts partway into the sent payload, as USO
segments do. is_frag_valid() now works out the expected first and last
payload words from that offset and reads them with memcpy(), since they
may be unaligned. pkt_dump() now takes a pointer to the payload words it
prints.

> diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
> index 2aadb95c61faf..f13e1c88d346d 100644
> --- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
> +++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c

[ ... ]

> @@ -965,12 +979,18 @@ static bool is_adjust_tail_supported(struct xsk_xdp_progs *skel_rx)
>  	return skel_rx->bss->adjust_value != -EOPNOTSUPP;
>  }
>  
> -static bool is_frag_valid(struct xsk_umem_info *umem, u64 addr, u32 len, u32 expected_pkt_nb,
> -			  u32 bytes_processed)
> +/* Check the first and last payload word of a frag of pkt. The UDP payload of
> + * a received packet starts at UDP payload offset pkt->payload_off of the sent
> + * packet, which is not 0 for a segment of a USO request.
> + */

[Severity: Low]
This isn't a bug, but is "not 0 for a segment of a USO request" accurate
here?

The first segment of a USO request starts at the beginning of the sent UDP
payload, so its payload_off is 0. Only the segments after it have a
non-zero offset. The commit message gets this right:

  "A segment after the first starts at a multiple of the segment size
  into that payload"

first_word_offset() also covers this case, since it returns PKT_HDR_PAD for
any off <= PKT_HDR_PAD. Later in the series, pkt_stream_uso() in
"selftests: xsk: add USO cases" fills the field like this:

    rx_pkt->payload_off = j * seg_size;

That gives 0 when j == 0.

The new payload_off comment in struct pkt in test_xsk.h has the same
wording:

    /* Offset into the UDP payload of the sent packet at which the UDP
     * payload of a received packet starts, 0 but for USO segments.
     */

Neither comment is changed later in the series. Could both comments say
that only USO segments after the first have a non-zero payload_off?

> +static bool is_frag_valid(struct xsk_umem_info *umem, u64 addr, u32 len,
> +			  const struct pkt *pkt, u32 bytes_processed)

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208120959.1194255-1-magnus.karlsson%40intel.com
