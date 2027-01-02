Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98819606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sat,  2 Jan 2027 01:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=K5sklsWu;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4H3lVB7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6EB20406A8;
	Sat,  2 Jan 2027 01:53:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C9IgKD1-P1Vi; Sat,  2 Jan 2027 01:53:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6BA53406C6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798854830;
	b=gJq+SfT4M1S+6VQ3TttMPC/cxwmx8w8XP5vSYKIJ0/kkV9pI+CcZaMxs4HMyZUYf/ejP
	 +qCk2O5gLScHl3Y7Fx3oFeUmmc8wHzBdUDatnWpeFou+RMLAM90OH9DT5YNlgErzD7stq
	 zX+Jc+wtUW5zTNnby8Qw8MznbYkYu0WSjSIfepFLWi8VlLCMojqcKY9s5vfzjYHtVVFT0
	 UtqiyJZLbpMj9V8BMnwNq0mPxanbwQxOKnUxJ4roil4vWAHliJF3v0FkRnUbJe2OSl6Yi
	 zMyPP1PZm/zScReR33I+7Je3xfwmWU4SfLxPpkRZuXBX5IVV88epa0bWIuJq2X6neMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798854830;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=266j7BW/+KLeo1fCA/tOywZs5FNbVHgC9IF48W1jl10=;
	b=rZyRD4gdXIbxJaxrgXTNZStFwwjzo2y54z+SQC5QZ4X6efjLef1gbnw1eTlbfcsNiwCg
	 j7fGjfNycm7GjlC+tu3Hp6LRVHAb+qjSsdn9djRT1IwKzPG+BZrNooR26Q1jBBhcV2Kyh
	 9lce4n2LLTpnSBzAZbnScAnPhFoiGlD+WbwxdHq9C4OZxnyt0fMk1HmFVLWjsn2jpA2Vh
	 T7BEizF+92sTEt7ClvgMaowhyYRrnmFMhShG8n+or5VPOwDb11g8MoCu/2bLEk95WqMVD
	 6Ovi4j/2pC5Ycf2chhowdS+gSkX8s+qB0qMQCHVFn6UPCHCZXPrttEJUxe6juFEZuJQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4H3lVB7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798854830;
	bh=266j7BW/+KLeo1fCA/tOywZs5FNbVHgC9IF48W1jl10=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=K5sklsWuhdvAinbUWLrHICzYjxPrrDIbgUyU6r1DZCZ5og+bEJZ6Y9UtrZc5Emvfm
	 tqQGgVA5NWv1GvzwrOE0RJQFvPJ4R2MbRHqQKjJRGQ/pJz3qA22etAAukvWhZiwc9D
	 BwyGtbQupZjLc6S2dyVuakXbPtUBzQJ5m0vplF930K3sojeyCf/pxDwR8iMi83TK+T
	 E1A1BQlNPRb4Y10phD9Qa3M5D1aaUfnpw8WA8IthbpkK1nXFFtr1rpg0t/DoXP2t+R
	 RQLdxKkGRWMxqyEVSe65p3hMa0q5tx4M39lg1czei11ne2BRRLnWrmD1Ulpz/yDA9T
	 pk+MsWJySHT7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6BA53406C6;
	Sat,  2 Jan 2027 01:53:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1551CD7
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 01:53:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EFC6D406A8
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 01:53:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7okslpWgI9Fo for <intel-wired-lan@lists.osuosl.org>;
 Sat,  2 Jan 2027 01:53:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AAD67406C6
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=H4H3lVB7
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AAD67406C6
 for <intel-wired-lan@lists.osuosl.org>; Sat,  2 Jan 2027 01:53:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E25FB60116;
 Sat,  2 Jan 2027 01:53:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8607A1F000C4;
 Sat,  2 Jan 2027 01:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798854825;
 bh=266j7BW/+KLeo1fCA/tOywZs5FNbVHgC9IF48W1jl10=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=H4H3lVB70c/D2wpTZTEbcjne4kX8+3jJQ7z3hw2OfWzfqL+S9AN6sJfjBqlPpQDPJ
 5VVnmgoEw3ZS2Ew2LDnNN2AUUWvDGfxZI41wYHFJH8OH03b03DVI4H+WG6WF/yIAUN
 3lI0AtetHlO4JbLDvq4QD5fhbN6S2C7sMXd6oQEctqxHMTGoiOOt17WoiRd2J5s0sE
 Ve339csrIDoMNaSrMYu2zcbuyH5sQM9y2eBYvR61EZT25tGotpgB4DhQWLEkEcgwXX
 sJx0ujNEcN42ErCA9C5YeDiWOe8wjdkBG8JpZ+715EyDcNQMHIVMPi9f8b8Pm/NRGC
 chqU62lZ5VJjg==
Message-ID: <sashiko-outbox-295127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: igb: I350 with MAS never links with a copper SFP, resets in a loop
To: "Khoa Truong" <foureight84@gmail.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <CACh_WdwauToKD1OtWXLkJV1VCXTqDKpE7rUYe5e8jGO90ECkpw@mail.gmail.com>
References: <CACh_WdwauToKD1OtWXLkJV1VCXTqDKpE7rUYe5e8jGO90ECkpw@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 01:53:45 +0000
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] igb: missing mandatory Signed-off-by trailer in commit message
- [High] igb: copper SFP fallthrough in igb_check_swap_media() enters
  wrong swap path
- [Medium] igb: checking module_plugged instead of sgmii_active misses
  SGMII copper
- [Medium] igb: runtime PM suspends before copper SFP copper_tries swap
  completes
- [Low] igb: missing Fixes trailer for MAS copper-media checks
- [Low] igb: stale copper_tries across igb_down() and igb_reset()
--

commit a912f86a338a150204a5859d489b8a5a4a032502
Author: Khoa Truong <foureight84@gmail.com>

> igb: I350 with MAS never links with a copper SFP, resets in a loop
>
> Hi,
>
> I have a Cisco ENCS 5400 with an I350 (8086:1522). Two of its ports
> have both an RJ45 jack and an SFP cage, and media auto sense (MAS) is
> turned on in the NVM.
>
> If a copper SFP is in the cage during startup, the port never links.
> It resets more than once a second and the log fills up with this:
>
>   igb 0000:02:00.1 nic3: MAS: changing media to fiber/serdes
>   igb 0000:02:00.1 nic3: Reset adapter
>
> It happened on 2 out of 2 cold boots. Setting the link down and up
> doesn't help. Plugging the SFP in again while the system is running
> usually works. The RJ45 jack on the same port stays dead until the SFP
> is removed.
>
> Kernel: 7.0.14-15-pve (Proxmox). The code is the same in mainline.
> SFP: FS SFP-GB-GE-T (1000BASE-T)
>
> You may be able to reproduce it without a reboot: leave the SFP in,
> unbind and bind the port in /sys/bus/pci/drivers/igb, then bring it
> up. One of my early test builds looped that way, but I didn't try it
> with the stock driver.
>
> What I think is going on:
>
> 1. The driver reads the SFP, sees 1000BASE-T, and sets the media type
> to copper with SGMII.
> 2. igb_check_swap_media() sees copper and takes it for the internal
> PHY, so it swaps to fiber/serdes and resets.
> 3. The reset reads the same SFP, sets copper again, and it starts over.
>
> Stopping the swap isn't enough. igb_watchdog_task() also forces the
> link down when the media is copper and MAS is on, so the port stays
> down even when the PHY has a link.
>
> The attached patch skips both for a plugged copper SFP. If the signal
> is gone for a few checks it still swaps, allowing the RJ45 jack to
> work again after the SFP is pulled.
>
> It looks like this started on the I350 with fb2308ba16bf ("igb: Enable
> media autosense for the i350."). That's based on reading the code, I
> didn't bisect it.
>
> Tested on 7.0.14-15-pve:
>
> - Copper SFP: links on 3 of 3 driver reloads and on a cold boot. An
> earlier version, without the copper_tries reset in the watchdog,
> linked on 6 of 6 reloads on the other port. 20,500 pings, no loss.
> - Fiber SFP and RJ45 jack: both still work.
> - Pulling the copper SFP: the RJ45 jack takes over.
>
> Not tested: a mainline build, an 82580, or any other copper SFP.
>
> I used Claude to trace the problem, write the patch and help with this
> report. The tests were run on my own hardware. The patch has no
> sign-off, so please treat it as a starting point.
>
> I still have the hardware and can test other fixes.
>
> Thanks,
> Khoa

[Severity: High]
This patch is missing a Signed-off-by trailer, which is required under the
Developer's Certificate of Origin before it can be applied.

[Severity: Low]
This fixes a standalone bug where a MAS port with a copper SFP resets in a
loop.  Because the defective copper-media checks were introduced before
fb2308ba16bf ("igb: Enable media autosense for the i350."), should this add:

  Fixes: 56cec249167b ("igb: Add new feature Media Auto Sense for 82580 dev=
ices only")

> diff --git a/drivers/net/ethernet/intel/igb/igb_main.c b/drivers/net/ethe=
rnet/intel/igb/igb_main.c
> index 23968e642d21d..8429ae05a6704 100644
> --- a/drivers/net/ethernet/intel/igb/igb_main.c
> +++ b/drivers/net/ethernet/intel/igb/igb_main.c
> @@ -2101,6 +2101,24 @@ static void igb_check_swap_media(struct igb_adapte=
r *adapter)
>  	ctrl_ext =3D rd32(E1000_CTRL_EXT);
>  	connsw =3D rd32(E1000_CONNSW);
> =20
> +	/* A copper SFP is reported as copper, but it is on the SerDes side, so
> +	 * it is already the alternate media. Leave it alone: a swap resets the
> +	 * port, which finds the same module and ends up back here. Without a
> +	 * signal for a few checks the module may have been removed, and then
> +	 * the swap is what gets us back to the internal PHY.
> +	 */
> +	if (hw->phy.media_type =3D=3D e1000_media_type_copper &&
> +	    hw->dev_spec._82575.module_plugged) {
> +		if (connsw & E1000_CONNSW_SERDESD) {
> +			adapter->copper_tries =3D 0;
> +			return;
> +		}
> +		if (adapter->copper_tries < 4) {
> +			adapter->copper_tries++;
> +			return;
> +		}
> +	}
> +
>  	/* need to live swap if current media is copper and we have fiber/serdes
>  	 * to go to.
>  	 */

[Severity: High]
When E1000_CONNSW_SERDESD stays clear for four checks, doesn't falling
through here enter the wrong media-swap path for a copper SFP?

Because media_type is e1000_media_type_copper, execution hits the
internal-copper check instead of the SerDes-to-copper branch.  When
E1000_CONNSW_AUTOSENSE_EN is set (as igb_enable_mas() does with SERDESD
low), swap_now stays false and the port can never fall back to RJ45.

When E1000_CONNSW_AUTOSENSE_EN is clear, case e1000_media_type_copper
writes E1000_CTRL_EXT_LINK_MODE_PCIE_SERDES instead of clearing to GMII.
igb_get_invariants_82575() then re-probes the SFP cage, so an idle copper
SFP keeps resetting every five ticks and a removed SFP needs two resets.

A copper SFP should instead follow the SerDes-to-copper path: assert
E1000_CONNSW_AUTOSENSE_CONF, check E1000_CONNSW_PHYSD and
!E1000_CONNSW_PHY_PDN, and clear E1000_CTRL_EXT_LINK_MODE_PCIE_SERDES.

[Severity: Medium]
Can PCI runtime PM suspend the device before this four-tick grace period
finishes?

Because igb_check_swap_media() returns without setting IGB_FLAG_MEDIA_RESET,
igb_watchdog_task() calls pm_schedule_suspend() with a 5-second timeout,
while four 2-second watchdog ticks take 8 seconds.

When a linked copper SFP is unplugged with runtime PM enabled,
igb_runtime_suspend() -> __igb_close() -> igb_down() cancels watchdog_timer
at 5 seconds and suspends the NIC in SGMII mode, blocking automatic failover
to the internal RJ45 PHY.

> @@ -5708,9 +5726,12 @@ static void igb_watchdog_task(struct work_struct *=
work)
>  			link =3D false;
>  	}
> =20
> -	/* Force link down if we have fiber to swap to */
> +	/* Force link down if we have fiber to swap to. A copper SFP is already
> +	 * using that side of the port.
> +	 */
>  	if (adapter->flags & IGB_FLAG_MAS_ENABLE) {
> -		if (hw->phy.media_type =3D=3D e1000_media_type_copper) {
> +		if (hw->phy.media_type =3D=3D e1000_media_type_copper &&
> +		    !hw->dev_spec._82575.module_plugged) {
>  			connsw =3D rd32(E1000_CONNSW);
>  			if (!(connsw & E1000_CONNSW_AUTOSENSE_EN))
>  				link =3D 0;

[Severity: Medium]
Should this check and the one in igb_check_swap_media() test
hw->dev_spec._82575.sgmii_active instead of module_plugged?

In igb_get_invariants_82575(), MDIO-based SGMII PHYs and I2C SGMII SFPs
with a failed EEPROM read set sgmii_active true while leaving module_plugged
false.  Those ports still have link forced down here and loop resetting,
whereas internal copper always has sgmii_active false.

> @@ -5729,6 +5750,8 @@ static void igb_watchdog_task(struct work_struct *w=
ork)
>  		if (!netif_carrier_ok(netdev)) {
>  			u32 ctrl;
> =20
> +			adapter->copper_tries =3D 0;
> +
>  			hw->mac.ops.get_speed_and_duplex(hw,
>  							 &adapter->link_speed,
>  							 &adapter->link_duplex);

[Severity: Low]
Can adapter->copper_tries remain stale across igb_down() or igb_reset()?

Clearing it only on carrier-up leaves a non-zero count if the interface is
bounced or reinitialized via igb_reinit_locked() while link is down without
SERDESD.  When the port comes back up, igb_check_swap_media() runs before
the SFP PHY asserts SERDESD and can trigger a premature media-swap reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CACh_WdwauToKD1OtWX=
LkJV1VCXTqDKpE7rUYe5e8jGO90ECkpw@mail.gmail.com?part=3D1
